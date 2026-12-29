# Put cmds first in PATH, so our wrappers win over the programs they wrap.
# Goes at the very end of each file, because installers like rustup add to PATH there too.
mark="# gr: cmds first in PATH"
cmds="$GR_ROOT/cmds"

put_last() {
    local file="$1"
    local line="$2"
    touch "$file"
    sed -i "\|$mark\$|d" "$file"
    # Don't join onto a last line that has no newline.
    if [ -n "$(tail -c1 "$file")" ]; then
        echo >>"$file"
    fi
    echo "$line $mark" >>"$file"
}

for user in gr root; do
    echo.section "Putting cmds first in PATH for $user"
    user_home="$(eval echo ~$user)"
    for file in "$user_home/.bashrc" "$user_home/.profile"; do
        put_last "$file" "case \"\$PATH\" in \"$cmds\":*) ;; *) export PATH=\"$cmds:\$PATH\" ;; esac"
        chown "$user:$user" "$file"
    done
    file="$user_home/.config/fish/config.fish"
    put_last "$file" "set -gx PATH $cmds (string match -v -- $cmds \$PATH)"
    chown "$user:$user" "$file"
done
