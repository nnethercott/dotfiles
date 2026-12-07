# my dotfiles 🥱

chezmoi downloads mise to `~/.local/bin/mise` (see `.chezmoiexternal.toml.tmpl`),
then runs `mise install` for the tools in `dot_config/mise/config.toml`.

```sh
chezmoi init \
    --apply https://github.com/nnethercott/dotfiles.git \
    --branch chezmoi-mise \
    --promptBool tmux=true
```
