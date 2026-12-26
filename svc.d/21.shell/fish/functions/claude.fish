# Keep Claude Code sessions inside the project they belong to, so they sync with it.
#
# Claude stores sessions in ~/.claude/projects/<cwd with every symbol as "-">. For
# folders under a synced root, that becomes a link to <cwd>/.claude/sessions.
# Everywhere else, sessions stay on this machine.
function __claude_link_sessions
    set -l roots $claude_synced_roots
    set -q roots[1]; or set roots ~/code ~/codegr
    set -l config ~/.claude
    set -q CLAUDE_CONFIG_DIR; and set config $CLAUDE_CONFIG_DIR

    set -l dir (pwd -P)
    set -l synced 0
    for root in (path resolve -- $roots)
        string match -q -- "$root/*" "$dir/"; and set synced 1
    end
    test $synced = 1; or return 0

    set -l name (string replace -ra '[^a-zA-Z0-9]' - -- $dir)
    # Claude shortens longer names and adds a hash, which we can't work out.
    test (string length -- $name) -le 200; or return 0
    set -l link $config/projects/$name
    set -l store $dir/.claude/sessions

    if test -L $link
        test (path resolve -- $link) = (path resolve -- $store); and test -d $store; and return 0
        command rm -- $link; or return 1 # left over from a replaced project
    else if test -d $link
        # Never move sessions from under a running Claude.
        for pid in (pgrep -x claude)
            if test (path resolve -- /proc/$pid/cwd) = $dir
                echo "claude: another session is open here, so sessions weren't moved into the project yet" >&2
                return 0
            end
        end
        command mkdir -p -m 700 -- $store $config/projects-backup; or return 1
        command cp -an -- $link/. $store/; or return 1
        command mv -- $link $config/projects-backup/$name-(date +%s); or return 1
    end

    command mkdir -p -- $config/projects; or return 1
    command mkdir -p -m 700 -- $store; or return 1
    # Sessions are plain text and can hold secrets, so keep them out of git.
    test -e $store/.gitignore; or echo '*' >$store/.gitignore
    command ln -s -- $store $link
end

function claude --wraps claude --description 'Claude Code, keeping sessions inside synced projects'
    set -l no_session -v --version -h --help accept-program agents attach auth auto-mode doctor \
        gateway import install logs mcp plugin plugins purge respawn rm setup-token stop kill \
        ultrareview update upgrade
    if not contains -- "$argv[1]" $no_session
        __claude_link_sessions; or echo "claude: couldn't link sessions into this project" >&2
    end
    command claude $argv
end
