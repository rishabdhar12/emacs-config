;; =========================
;; Package Setup
;; =========================

(require 'package)

(setq package-archives
      '(("melpa" . "https://melpa.org/packages/")
        ("gnu" . "https://elpa.gnu.org/packages/")))

(package-initialize)

(unless package-archive-contents
  (package-refresh-contents))

;; =========================
;; Evil Setup (Vim Mode)
;; =========================

(setq evil-want-C-u-scroll t)
(setq evil-want-C-i-jump nil)

(unless (package-installed-p 'evil)
  (package-install 'evil))

(require 'evil)
(evil-mode 1)

;; =========================
;; Leader Key Setup
;; =========================

(define-key evil-normal-state-map (kbd "SPC") nil)

(defvar my/leader-map (make-sparse-keymap)
  "Leader keymap.")

(define-key evil-normal-state-map (kbd "SPC") my/leader-map)

(defun my/open-dired ()
  (interactive)
  (dired default-directory))

(define-key my/leader-map (kbd "e") #'my/open-dired)
(define-key my/leader-map (kbd "f f") #'find-file)
(define-key my/leader-map (kbd "f b") #'ibuffer)


(with-eval-after-load 'dired
  (evil-define-key 'normal dired-mode-map
    (kbd "q")
    #'switch-to-buffer))

;; =========================
;; C IDE Setup (WORKING)
;; =========================

(dolist (pkg '(lsp-mode
               lsp-ui
               company))
  (unless (package-installed-p pkg)
    (package-install pkg)))

(require 'lsp-mode)
(require 'lsp-ui)
(require 'company)

;; Enable LSP for C/C++
(add-hook 'c-mode-hook #'lsp)
(add-hook 'c++-mode-hook #'lsp)

;; Enable company globally
(global-company-mode 1)

(setq company-minimum-prefix-length 1)
(setq company-idle-delay 0.0)

;; Make LSP use company
(setq lsp-completion-provider :capf)

(add-hook 'lsp-mode-hook #'lsp-ui-mode)

(setq lsp-idle-delay 0.2)
(setq lsp-prefer-flymake t)

(define-key my/leader-map (kbd "c c") #'compile)

;; =========================
;; UI Minimal Setup
;; =========================

(setq inhibit-startup-screen t)
(setq inhibit-startup-echo-area-message t)
(setq initial-scratch-message nil)
(setq initial-buffer-choice nil)

(mapc #'disable-theme custom-enabled-themes)

(unless (package-installed-p 'gruber-darker-theme)
  (package-install 'gruber-darker-theme))

(load-theme 'gruber-darker t)

;; (set-face-attribute 'default nil :height 140)

(set-face-attribute 'default nil :family " Liga SFMono Nerd Font" :height 130 :weight 'normal)


(menu-bar-mode -1)
(tool-bar-mode -1)
(scroll-bar-mode -1)
(blink-cursor-mode 0)

(setq frame-title-format "%b")

(global-display-line-numbers-mode 1)
(setq display-line-numbers-type 'relative)

(setq ring-bell-function 'ignore)

;; =========================
;; Evil Commentary (gcc)
;; =========================

(unless (package-installed-p 'evil-commentary)
  (package-install 'evil-commentary))

(require 'evil-commentary)
(evil-commentary-mode)

;; =========================
;; Vim-style Window Navigation
;; =========================

(global-set-key (kbd "C-h") #'windmove-left)
(global-set-key (kbd "C-l") #'windmove-right)
(global-set-key (kbd "C-j") #'windmove-down)
(global-set-key (kbd "C-k") #'windmove-up)

(define-key my/leader-map (kbd "c r") #'compile)

;; =========================
;; live grep
;; =========================
(dolist (pkg '(consult vertico orderless))
  (unless (package-installed-p pkg)
    (package-install pkg)))

(require 'consult)
(require 'vertico)
(require 'orderless)

(vertico-mode)
(setq completion-styles '(orderless basic))

(define-key my/leader-map (kbd "f /") #'consult-ripgrep)

;; ===================================
;; Use block cursor in all Evil states
;; ===================================

(setq evil-insert-state-cursor 'box)
(setq evil-normal-state-cursor 'box)
(setq evil-visual-state-cursor 'box)
(setq evil-replace-state-cursor 'box)
(setq evil-operator-state-cursor 'box)
(setq evil-motion-state-cursor 'box)
(setq evil-emacs-state-cursor 'box)

;; Auto-complete brackets
(electric-pair-mode 1)

(ido-mode 1)
