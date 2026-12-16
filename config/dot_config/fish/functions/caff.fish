function caff --wraps=pgrep
    if not type -q caffeinate; or not type -q tmux
        echo "caff: requires caffeinate and tmux" >&2
        return 1
    end

    if test (count $argv) -eq 0
        echo "usage: caff <pgrep-args>..." >&2
        return 1
    end

    set -l pids (pgrep $argv)
    set -l pgrep_status $status
    if test $pgrep_status -gt 1
        return $pgrep_status
    end
    if test $pgrep_status -ne 0 -o (count $pids) -eq 0
        echo "caff: no matching process found" >&2
        return 1
    end

    set -l pid $pids[1]
    if tmux has-session -t =caffeinate 2>/dev/null
        tmux new-window -d -t =caffeinate -n "caff-$pid" -- caffeinate -diu -w $pid
    else
        tmux new-session -d -s caffeinate -n "caff-$pid" -- caffeinate -diu -w $pid
    end
end
