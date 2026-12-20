;;; init.el --- Emacs configuration -*- lexical-binding: t; -*-

(setq custom-file (locate-user-emacs-file "custom.el"))
(load custom-file t)

;;; Packages

(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
(setq use-package-always-ensure t)

;;; Theme

(use-package catppuccin-theme
  :init (setq catppuccin-flavor 'mocha)
  :config (load-theme 'catppuccin t))

;;; Vim keybindings

(use-package evil
  :init (setq evil-want-keybinding nil ; required by evil-collection
              evil-undo-system 'undo-redo)
  :config (evil-mode 1))

(use-package evil-collection
  :after evil
  :config (evil-collection-init))

;;; GPG editing

(use-package epa-file
  :ensure nil
  :init (setq epg-gpg-program "/opt/homebrew/bin/gpg"
              epa-armor t)
  :config
  ;; Default only matches .gpg; the suffix group covers backup files.
  (setq epa-file-name-regexp
        "\\.\\(gpg\\|asc\\|pgp\\)\\(~\\|\\.~[0-9]+~\\)?\\'")
  (epa-file-name-regexp-update))
