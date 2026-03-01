# alacritty-theme-selector

Alacritty Base16 theme selector project.

- Interactive picker: `fzf`
- Theme source: `ext/base16-alacritty/colors` (git submodule)
- Applies theme includes to templates in `~/.config/alacritty`
- Runs `process-templates` in your Alacritty config directory after apply

## Install

```bash
make install
```

This installs:
- `~/.local/bin/alacritty-theme-selector` (symlink)
- `~/.local/bin/alacritty-switch` (symlink)
- `~/.config/alacritty/alacritty.dark.template.toml` (if missing)
- `~/.config/alacritty/alacritty.light.template.toml` (if missing)

Template examples live in this repo as:
- `alacritty.dark.template.toml.example`
- `alacritty.light.template.toml.example`
