# # 🌙 Dotfiles

	ᕕ(╭ರ╭ ͟ʖ╮•́)⊃¤=(————-

![Hyprland](https://img.shields.io/badge/Hyprland-58E1FF?style=for-the-badge&logo=hyprland&logoColor=black)
![Arch Linux](https://img.shields.io/badge/Arch%20Linux-1793D1?style=for-the-badge&logo=arch-linux&logoColor=white)
![Neovim](https://img.shields.io/badge/Neovim-57A143?style=for-the-badge&logo=neovim&logoColor=white)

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

| Origen | Destino |
|---|---|
| `~/dotfiles/nvim` | `~/.config/nvim` |

### 🔤 Fuentes
| Paquete | Descripción |
|---|---|
| `ttf-jetbrains-mono-nerd` | Fuente monoespaciada con iconos Nerd Font |

---
