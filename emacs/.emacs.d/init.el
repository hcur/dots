;; -*- lexical-binding: t -*-

(setq user-full-name "Hayden Curfman"
      user-mail-address "hlc1@williams.edu")

(eval-and-compile
  (setq gc-cons-threshold 402653184
	gc-cons-percentage 0.6))

(setq native-comp-async-report-warnings-errors nil)

(fringe-mode 0)

(set-face-attribute 'default nil :font "FiraCode Nerd Font-12")

(menu-bar-mode -1)
(tool-bar-mode -1)
(scroll-bar-mode -1)
(horizontal-scroll-bar-mode -1)

(pixel-scroll-mode 1)

(setq auto-save-default nil
      ring-bell-function 'ignore ; no bell ring
      create-lockfiles nil       ; lockfiles are annoying
      )

(electric-pair-mode 1)

(auto-save-mode -1)

(setq mac-command-modifier 'meta)
(setq mac-option-modifier 'super)

(require 'package)
(add-to-list 'package-archives
	     '("melpa" . "https://melpa.org/packages/") t)

(use-package mood-line
  :ensure t
  :config
  (mood-line-mode)
  :custom
  (mood-line-glyph-alist mood-line-glyphs-fira-code))

(use-package nordic-night-theme
  :ensure t
  )

(use-package sculpture-themes
  :ensure t
  )

(defun fix-org-indent-face (&rest _)
  "Make org-indent and org-hide faces always match the current theme's background."
  (let ((bg (face-attribute 'default :background)))
    (dolist (face '(org-indent org-hide))
      (when (facep face)
	(set-face-attribute face nil :background bg :foreground bg)))))

(add-hook 'enable-theme-functions #'fix-org-indent-face)

(with-eval-after-load 'org
  (fix-org-indent-face))

(load-theme 'sculpture-themes-dark :no-confirm)

(use-package all-the-icons
  :ensure t
  :if (display-graphic-p))

(use-package evil
  :ensure t
  :init
  (evil-mode))

(use-package helm
  :ensure t
  :config
  (helm-mode 1)

  (setq helm-M-x-fuzzy-match t
	helm-buffers-fuzzy-matching t
	helm-recentf-fuzzy-match t)
  
  (global-set-key (kbd "M-x") 'helm-M-x)
  (global-set-key (kbd "C-x b") 'helm-mini)
  (global-set-key (kbd "C-x C-f") 'helm-find-files)
  )

(use-package nix-mode
  :ensure t
  :mode "\\.nix\\'")

(setq org-startup-indented t
      org-hide-leading-stars t)

(add-hook 'org-mode-hook #'visual-line-mode)

(with-eval-after-load 'oc
  (setq org-cite-export-processors
	'((latex biblatex)
	  (t csl))))

(setq gc-cons-threshold (* 2 1000 1000))
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-selected-packages
   '(all-the-icons evil helm mood-line nix-mode nordic-night-theme
		   nyx-theme sculpture-themes)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
