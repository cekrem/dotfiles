/opt/homebrew/bin/brew shellenv | source

set -gx EDITOR nvim
set -gx VISUAL nvim
set -gx hydro_multiline true
set -gx hydro_fetch true

if status is-interactive
    # make !! work
    function last_history_item
        echo $history[1]
    end
    abbr -a !! --position anywhere --function last_history_item
    abbr -a otel "docker run --rm -it -p 18888:18888 -p 4317:18889 -p 4318:18890 -e DOTNET_DASHBOARD_UNSECURED_ALLOW_ANONYMOUS='true' -d --name aspire-dashboard mcr.microsoft.com/dotnet/aspire-dashboard:latest"

    zoxide init fish | source
end

# Added by OrbStack: command-line tools and integration
# This won't be added again if you remove it.
source ~/.orbstack/shell/init2.fish 2>/dev/null || :

function restish
    command restish $argv
end
