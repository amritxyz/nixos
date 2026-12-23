{ config, pkgs, lib, ... }:

{
    programs.bash = {
        enable = true;
        enableCompletion = true;

        historyControl = [ "ignoredups" "ignorespace" ];

        shellAliases = {
            nrs = "sudo nixos-rebuild switch --flake ~/.local/git-repos/nixos#nyx";
            nru = "nix flake update";

            grep = "grep --color=auto";
            ls = "ls -F --color=auto";
            l = "ls -lF --color=auto";
            la = "ls -AF --color=auto";
            ll = "ls -lAF --color=auto";

            c = "clear";
            t = "tmux";
            ta = "tmux a";
            e = "exit";

            torrent = "qbittorrent";

            rr = "cd ~/.config/mango && ls -AF";
            h = "cd ~ && ls -AF";
            cf = "cd ~/.config && ls -AF";
            mu = "cd ~/.local/music && ls -AF";
            aud = "cd ~/.local/audio && ls -AF";
            dl = "cd ~/.local/dl && ls -AF";
            dox = "cd ~/.local/dox && ls -AF";
            dev = "cd ~/.local/dev && ls -AF";
            pra = "cd ~/.local/practice && ls -AF";
            vid = "cd ~/.local/vids && ls -AF";
            img = "cd ~/.local/img && ls -AF";
            sss = "cd ~/.local/img/ss && ls -AF";
            nt = "cd ~/.local/dox/notes && ls -AF";
            gitr = "cd ~/.local/git-repos && ls -AF";
            tmp = "cd /opt/void && ls -AF";
            hs = "cd ~/.local/hugo-dir && ls -AF";
            hss = "hugo server --noHTTPCache";

            ff = "fastfetch";
            yta = "yt-dlp -x --audio-format mp3";

            ".." = "cd .. && ls -AF";
            "..." = "cd ../../ && ls -AF";
        };

        initExtra = ''
            # Source the aliasrc.
            [ -f "${config.xdg.configHome}/shell/aliasrc" ] &&
                source "${config.xdg.configHome}/shell/aliasrc"

            if [ -f "${config.xdg.configHome}/fzf/color" ]; then
                export FZF_DEFAULT_OPTS="$(cat "${config.xdg.configHome}/fzf/color")"
            fi

            export SSH_AUTH_SOCK="$(gpgconf --list-dirs agent-ssh-socket 2>/dev/null || true)"
            export GPG_TTY="$(tty 2>/dev/null || true)"

            export JDK_JAVA_OPTIONS="-Djava.util.prefs.userRoot=${config.xdg.configHome}/java -Dsun.java2d.opengl=true -Dawt.useSystemAAFontSettings=on -Dswing.defaultlaf=com.sun.java.swing.plaf.gtk.GTKLookAndFeel -Dswing.aatext=true"

            __prompt() {
                local e=$? d=$PWD h j='\j' __b="" __v=""

                __v=''${VIRTUAL_ENV##*/}
                j=''${j@P}

                while [[ $d ]]; do
                    if [[ -e $d/.git ]]; then
                        h=$d/.git

                        [[ -f $h ]] && {
                            read -r h < "$h"
                            h=''${h#gitdir: }
                            [[ $h == /* ]] || h=$d/$h
                        }

                        [[ -r $h/HEAD ]] && read -r h < "$h/HEAD"
                        [[ $h == 'ref: refs/heads/'* ]] && __b=''${h#ref: refs/heads/}
                        break
                    fi

                    d=''${d%/*}
                done

                PS1='\n\[\e[94m\]\w'
                [[ -n $__b ]] && PS1+=" \[\e[92m\]\($__b)"
                ((e)) && PS1+=" \[\e[91m\][$e]"
                [[ -n $__v ]] && PS1+=" \[\e[96m\]\($__v)"
                ((j)) && PS1+=" \[\e[93m\]&$j"
                PS1+='\n\[\e[90m\]\\$\[\e[0m\] '
            }

            PROMPT_COMMAND=__prompt

            shopt -s autocd
            stty -ixon -ixoff

            export BAT_THEME="gruvbox-dark"
        '';
    };

    home.sessionVariables = {
        EDITOR = "nvim";
        TERMINAL = "foot";
        BROWSER = "firefox";

        HISTFILE = "${config.xdg.stateHome}/bash/history";
        INPUTRC = "${config.xdg.configHome}/shell/inputrc";
        BASH_COMPLETION_USER_FILE = "${config.xdg.configHome}/bash-completion/bash_completion";
        WGETRC = "${config.xdg.configHome}/wget/wgetrc";

        CARGO_HOME = "${config.xdg.dataHome}/cargo";
        RUSTUP_HOME = "${config.xdg.dataHome}/rustup";

        GOPATH = "${config.xdg.dataHome}/go";
        GOMODCACHE = "${config.xdg.cacheHome}/go/mod";

        GNUPGHOME = "${config.xdg.configHome}/gnupg";
        PASSWORD_STORE_DIR = "${config.xdg.dataHome}/pass";

        PYTHONSTARTUP = "${config.xdg.configHome}/python/pythonrc";
        PYTHON_HISTORY = "${config.xdg.stateHome}/python_history";
        PYTHONPYCACHEPREFIX = "${config.xdg.cacheHome}/python";
        PYTHONUSERBASE = "${config.xdg.dataHome}/python";
        PYENV_ROOT = "${config.xdg.dataHome}/pyenv";

        NODE_REPL_HISTORY = "${config.xdg.dataHome}/node_repl_history";
        NPM_CONFIG_USERCONFIG = "${config.xdg.configHome}/npm/npmrc";

        DOCKER_CONFIG = "${config.xdg.configHome}/docker";
        MACHINE_STORAGE_PATH = "${config.xdg.dataHome}/docker-machine";
        OLLAMA_MODELS = "${config.xdg.dataHome}/ollama/models";

        TEXMFHOME = "${config.xdg.dataHome}/texmf";
        TEXMFVAR = "${config.xdg.cacheHome}/texlive/texmf-var";
        TEXMFCONFIG = "${config.xdg.configHome}/texlive/texmf-config";

        PHP_HISTFILE = "${config.xdg.stateHome}/php/history";

        PSQLRC = "${config.xdg.configHome}/pg/psqlrc";
        PSQL_HISTORY = "${config.xdg.stateHome}/psql_history";
        PGPASSFILE = "${config.xdg.configHome}/pg/pgpass";
        PGSERVICEFILE = "${config.xdg.configHome}/pg/pg_service.conf";

        REDISCLI_HISTFILE = "${config.xdg.dataHome}/redis/rediscli_history";
        REDISCLI_RCFILE = "${config.xdg.configHome}/redis/redisclirc";
    };

    home.sessionPath = [
        "${config.xdg.dataHome}/npm/bin"
        "${config.home.homeDirectory}/.local/bin"
        "${config.home.homeDirectory}/.local/bin/statusbar"
    ];
}
