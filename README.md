# Ferrum
A 100% Rust-based Arch Linux rice, with a bit of a frost-oriented theme.

### Environment
- WM: Niri
- Bar: Ironbar
- Launcher: Worf
- Terminal: Alacritty
- Shell: Fish
- Prompt: Starship
- Multiplexer: Ztmux
- Fetch: Macchina

### Appearance
- Color palette: Catppuccin Frappé
- Icon theme: Tela Circle
- Fonts:
    - Google Sans Code (Nerd Font)
    - Font Awesome 7 Free

## Dependencies
```bash
sudo pacman -Sy ttf-googlesanscode-nerd otf-font-awesome alacritty niri ironbar wmctrl macchina
cargo install worf-launcher stow
```

## Installation
```
git clone -b ferrum --single-branch https://github.com/ClaraCF/dotfiles
cd dotfiles
stow -t ~/ --dotfiles .
```
