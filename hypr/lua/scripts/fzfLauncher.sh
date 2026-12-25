#!/usr/bin/env bash
# Hypr Launcher — GUI-only fzf launcher for Hyprland/Wayland.

shopt -s nullglob
set -o pipefail
IFS=$'\n\t'

# ------------------------------ Shell setup -------------------------------
if ! { exec 0>&3; } >/dev/null 2>&1; then exec 3>/dev/null; fi
readonly DEL=$'\034'

# ------------------------------ Configuration -----------------------------
FZF_COMMAND=${FZF_COMMAND:-fzf}
TERMINAL_COMMAND=${TERMINAL_COMMAND:-'kitty -e'}
GLYPH_DESKTOP=${GLYPH_DESKTOP:-'  '}
GLYPH_PROMPT=${GLYPH_PROMPT:-'# '}

# ------------------------------ Desktop entries ---------------------------
list-entries() {
    local base file
    local -a dirs=() files=()

    IFS=: read -r -a dirs <<< "${XDG_DATA_HOME:-$HOME/.local/share}:${XDG_DATA_DIRS:-/usr/local/share:/usr/share}"
    for base in "${dirs[@]}"; do
        [[ -d $base/applications ]] || continue
        while IFS= read -r -d '' file; do
            files+=("$file")
        done < <(find "$base/applications" -type f -name '*.desktop' -print0 2>/dev/null)
    done

    ((${#files[@]})) || return 0

    # Sort by the visible application name (field 3), not by the file path.
    entries "${files[@]}" | sort -t "$DEL" -k3,3
}

entries() {
    local file id
    local -A seen=()
    local -a unique_files=()

    # Keep the first occurrence according to XDG_DATA_HOME / XDG_DATA_DIRS priority.
    for file in "$@"; do
        id=${file#*/applications/}
        id=${id//\//-}
        [[ -n ${seen[$id]+x} ]] && continue
        seen[$id]=1
        unique_files+=("$file")
    done

    ((${#unique_files[@]})) || return 0

    # Parse all desktop files in one awk process instead of spawning awk once per file.
    awk -v pre="$GLYPH_DESKTOP" -v delim="$DEL" '
        function emit(    i) {
            if (app && !hidden) {
                printf "%s%sdesktop%s\033[33m%s%s\033[0m\n", current_file, delim, delim, pre, name
                for (i=1; i<=n; i++) {
                    if (!actionHidden[i])
                        printf "%s%sdesktop%s\033[33m%s%s\033[0m (%s)%s%s\n", current_file, delim, delim, pre, name, actionName[i], delim, actionKey[i]
                }
            }
        }
        FNR == 1 {
            if (NR > 1) emit()
            current_file=FILENAME
            app=0; hidden=0; name=""; block=""; n=0
        }
        $0 == "[Desktop Entry]" { block="entry"; next }
        /^\[Desktop Action / {
            block="action"
            key=$0
            sub(/^\[Desktop Action /,"",key)
            sub(/\]$/,"",key)
            actionKey[++n]=key
            actionName[n]=""; actionHidden[n]=0
            next
        }
        /^\[/ { block="other"; next }
        block == "entry" {
            if ($0 == "Type=Application") app=1
            else if ($0 == "NoDisplay=true" || $0 == "Hidden=true") hidden=1
            else if (/^Name=/ && name == "") { sub(/^Name=/,""); name=$0 }
        }
        block == "action" {
            if ($0 == "NoDisplay=true") actionHidden[n]=1
            else if (/^Name=/ && actionName[n] == "") { sub(/^Name=/,""); actionName[n]=$0 }
        }
        END { if (NR > 0) emit() }
    ' "${unique_files[@]}"
}

# ------------------------------ Desktop launching -------------------------
generate-command() {
    local file=${1-} action=${2-} target path='' terminal=0 exec_command='' quoted_path='' prefix=''

    [[ -r $file ]] || return 1

    if [[ -n $action ]]; then
        target="Desktop Action $action"
    else
        target='Desktop Entry'
    fi

    IFS="$DEL" read -r path terminal exec_command < <(
        awk -v target="$target" -F= '
            BEGIN { active=0; cmd=""; path=""; term=0 }
            /^\[/ {
                section=$0
                sub(/^\[/,"",section)
                sub(/\]$/,"",section)
                active=(section==target)
            }
            active && /^Exec=/ && cmd=="" {
                sub(/^Exec=/,"")
                gsub(/%[fFuUdDnNickvm]/,"")
                cmd=$0
            }
            active && /^Path=/ && path=="" {
                sub(/^Path=/,"")
                path=$0
            }
            active && /^Terminal=true$/ { term=1 }
            END {
                if (cmd=="") exit 1
                printf "%s\034%d\034%s\n",path,term,cmd
            }
        ' "$file"
    ) || return 1

    [[ -n $exec_command ]] || {
        printf 'No Exec entry found in %s\n' "$file" >&2
        return 1
    }

    if [[ -n $path ]]; then
        printf -v quoted_path '%q' "$path"
        prefix="cd -- $quoted_path && "
    fi

    if [[ $terminal == 1 ]]; then
        printf '%s%s %s\n' "$prefix" "$TERMINAL_COMMAND" "$exec_command"
    else
        printf '%sexec %s\n' "$prefix" "$exec_command"
    fi
}

run-desktop() {
    local command

    # Call the function directly: avoids starting this script a second time.
    command=$(generate-command "$@") || return $?
    [[ -n $command ]] || return 1
    printf 'Generated launch command: %s\n' "$command" >&3

    # Detach the application from the temporary launcher terminal/session.
    setsid /bin/sh -c "$command" >/dev/null 2>&1 </dev/null &
}

# ------------------------------ Main launcher -----------------------------
main() {
    local selection selected_file selected_action output_file temp_dir
    local -a output_lines=()

    case ${1-} in
        list-entries|generate-command|run-desktop) "$@"; return $? ;;
    esac

    # Keep fzf's output on a real file. This is more reliable when the launcher
    # itself is started inside a terminal spawned by Hyprland.
    temp_dir=$(mktemp -d) || return 1
    output_file="$temp_dir/fzf-output"
    trap 'rm -rf -- "$temp_dir"' EXIT

    if ! "$FZF_COMMAND" --ansi +s -x -d "$DEL" --nth ..3 --with-nth 3 \
        --print-query --no-multi --cycle \
        --bind 'start:unbind(j,k)' \
        --bind 'j:down' \
        --bind 'k:up' \
        --bind 'esc:rebind(j,k)' \
        --prompt="$GLYPH_PROMPT" --header='' --no-info --margin='1,2' \
        --color='16,gutter:-1,pointer:green,marker:green' \
        < <(list-entries) > "$output_file"; then
        return 1
    fi

    mapfile -t output_lines < "$output_file"
    ((${#output_lines[@]} > 0)) || return 1

    # fzf prints the query first and the selected entry last.
    selection=${output_lines[${#output_lines[@]}-1]-}
    [[ -n $selection && $selection == *"$DEL"* ]] || return 1

    IFS="$DEL" read -r selected_file _ _ selected_action <<< "$selection"
    [[ -n $selected_file ]] || return 1

    # Detach the selected GUI application from the launcher terminal.
    run-desktop "$selected_file" "$selected_action" >/dev/null 2>&1
}

main "$@"
