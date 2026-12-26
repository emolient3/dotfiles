# 🌙 Dotfiles

![Hyprland](https://img.shields.io/badge/Hyprland-58E1FF?style=for-the-badge&logo=hyprland&logoColor=black)
![Arch Linux](https://img.shields.io/badge/Arch%20Linux-1793D1?style=for-the-badge&logo=arch-linux&logoColor=white)
![WSL](https://img.shields.io/badge/WSL-Ubuntu-E95420?style=for-the-badge&logo=windows&logoColor=white)
![Neovim](https://img.shields.io/badge/Neovim-57A143?style=for-the-badge&logo=neovim&logoColor=white)

---

## 🖥️ Plataformas soportadas

Este repositorio mantiene **dos versiones** de las configuraciones que dependen del sistema operativo:

| Plataforma | Sufijo | Máquinas |
|---|---|---|
| **Arch Linux** | *(sin sufijo)* | Desktop |
| **WSL** | `-wsl` | PC y laptop |

| Archivo | Arch/Linux | WSL |
|---|---|---|
| Shell zsh | `.zshrc` | `.zshrc-wsl` |
| File manager lf | `lf/lfrc` | `lf/lfrc-wsl` |

- **`.zshrc`** → Powerlevel10k, kitty, hyprland, VPN (tun\*), spicetify, cargo, nvm.
- **`.zshrc-wsl`** → Powerlevel10k, `eza`, autosuggestions, navegación con fzf, PATH para WSL.
- **`lf/lfrc`** → atajos de Arch: kitty, `ctpv`, `zen`, `mpv`, `kitten icat`.
- **`lf/lfrc-wsl`** → atajos para moverte por **Windows** (`/mnt/c/Users/...`), `fzf-preview`, `nvim`, copiar/cortar/pegar.

---

## 📦 Stack

### 🪟 Window Manager
| Paquete | Descripción |
|---|---|
| [`hyprland`](https://github.com/hyprwm/hyprland) | Compositor Wayland  |

### 💻 Terminal
| Paquete | Descripción |
|---|---|
| [`kitty`](https://github.com/kovidgoyal/kitty)  | Emulador de terminal|
| `zsh` | Shell |

### 📁 File Manager
| Paquete | Descripción |
|---|---|
| `lf` | Gestor de archivos en terminal |
| [`ctpv-git`](https://github.com/NikitaIvanovV/ctpv) | Previsualizador de archivos para `lf` |
### 🛠️ AUR
| Paquete | Descripción |
|---|---|
| `bat` | resaltado de sintaxis |
| `chafa` | Renderizado de imágenes en terminal |

### ✏️ Editor (config en `nvim/`)
| Paquete | Descripción |
|---|---|
| `neovim` | Editor de texto modal |
| [`LazyVim`](https://lazyvim.org) | Distro de configuración para Neovim |

La configuración de Neovim vive en [`nvim/`](./nvim) y se enlaza con:

```bash
ln -s ~/dotfiles/nvim ~/.config/nvim
```

- Los plugins se sincronizan vía [`lazy-lock.json`](./nvim/lazy-lock.json) con `:Lazy sync`.
- Los LSP/linters se instalan con Mason según `nvim/lua/config/` (usa `:MasonInstallAll`).

---

## 🔗 Symlinks

### Arch Linux / Desktop

```bash
ln -sf ~/dotfiles/nvim ~/.config/nvim
ln -sf ~/dotfiles/.zshrc ~/.zshrc
ln -sf ~/dotfiles/lf/lfrc ~/.config/lf/lfrc
ln -sf ~/dotfiles/lf/icons ~/.config/lf/icons
```

### WSL (PC y laptop)

```bash
ln -sf ~/dotfiles/nvim ~/.config/nvim
ln -sf ~/dotfiles/.zshrc-wsl ~/.zshrc
ln -sf ~/dotfiles/lf/lfrc-wsl ~/.config/lf/lfrc
ln -sf ~/dotfiles/lf/icons ~/.config/lf/icons
```

| Origen | Destino |
|---|---|
| `~/dotfiles/nvim` | `~/.config/nvim` |
| `~/dotfiles/.zshrc` | `~/.zshrc` *(Arch)* |
| `~/dotfiles/.zshrc-wsl` | `~/.zshrc` *(WSL)* |
| `~/dotfiles/lf/lfrc` | `~/.config/lf/lfrc` *(Arch)* |
| `~/dotfiles/lf/lfrc-wsl` | `~/.config/lf/lfrc` *(WSL)* |
| `~/dotfiles/lf/icons` | `~/.config/lf/icons` |

### 🔤 Fuentes
| Paquete | Descripción |
|---|---|
| `ttf-jetbrains-mono-nerd` | Fuente monoespaciada con iconos Nerd Font |

---
