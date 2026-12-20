# emacs package

Stow package for terminal Emacs (`brew install emacs`) configuration. Installs `~/.config/emacs/`.

## Structure

```
.config/emacs/
├── early-init.el     # redirects generated files out of the repo
└── init.el           # packages, theme, evil, GPG editing
```

Packages and `custom.el` live in `~/.local/share/emacs/` as Real files.
Emacs ignores `~/.config/emacs/` if `~/.emacs.d/` or `~/.emacs` exists.
