function found
  command -v $argv > /dev/null 2>&1
end

set fish_greeting ""

if [ -d ~/.local/share/python-env/ ]
  set -gx PATH "$HOME/.local/share/python-env/bin/:$PATH"
end

if found brew
  if [ -d "/opt/homebrew/opt/coreutils/libexec/gnubin" ]
    set -gx PATH "/opt/homebrew/opt/coreutils/libexec/gnubin:$PATH"
  end
  if [ -d "/opt/homebrew/opt/findutils/libexec/gnubin" ]
    set -gx PATH "/opt/homebrew/opt/findutils/libexec/gnubin:$PATH"
  end
  set -gx HOMEBREW_NO_ENV_HINTS 1
end

if [ "$TERM_PROGRAM" != "vscode" ]
    found oh-my-posh && oh-my-posh init fish -c ~/.config/fish/omp.yaml | source -
end

if status is-interactive
    found fzf    && fzf --fish | source
    found zoxide && zoxide init --cmd cd fish | source

    if found nvim
      set -gx EDITOR "nvim"
      set -gx MANPAGER "nvim +Man!"
    end

    if found virsh
      set -gx LIBVIRT_DEFAULT_URI qemu:///system
    end

    found "$EDITOR" && alias v   "$EDITOR"
    found sudoedit  && alias V   "sudoedit"
    found eza       && alias ls  "eza"
    found bat       && alias cat "bat"
    found mktemp    && alias cdt "cd (mktemp -d)"
                       alias ":q" exit

    function y
      found yazi || return false
	    set tmp (mktemp -t "yazi-cwd.XXXXXX")
	    yazi $argv --cwd-file="$tmp"
	    if read -z cwd < "$tmp"; and [ -n "$cwd" ]; and [ "$cwd" != "$PWD" ]
	    	builtin cd -- "$cwd"
	    end
	    rm -f -- "$tmp"
    end
end

if [ -e ~/.iterm2_shell_integration.fish ]
  source ~/.iterm2_shell_integration.fish
end

function auto_venv --on-variable PWD
    if [ -d .venv ]
        if not set -q VIRTUAL_ENV; or [ (realpath "$VIRTUAL_ENV") != (realpath .venv) ]
            source .venv/bin/activate.fish
        end
    else
        if set -q VIRTUAL_ENV
            deactivate
        end
    end
end
