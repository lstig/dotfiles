;;; early-init.el --- startup paths -*- lexical-binding: t; -*-

;; ~/.config/emacs is a symlink into the dotfiles repo, so generated files
;; (packages, history) are kept outside it.
(setq user-emacs-directory
      (expand-file-name "emacs/" (or (getenv "XDG_DATA_HOME") "~/.local/share")))
(make-directory user-emacs-directory t)
(setq package-user-dir (expand-file-name "elpa" user-emacs-directory))
