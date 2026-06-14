;;----------------------------------------------------
;; GENERAL
;;----------------------------------------------------
(setq inhibit-startup-message t)
(global-linum-mode 1)
(setq use-dialog-box 0)
(setq-default indent-tabs-mode nil)
(setq kill-whole-line t)

;;----------------------------------------------------
;; PACKAGES
;;----------------------------------------------------

;; Added by Package.el.  This must come before configurations of
;; installed packages.  Don't delete this line.  If you don't want it,
;; just comment it out by adding a semicolon to the start of the line.
;; You may delete these explanatory comments.
(require 'package)

(when (featurep 'package)
  (let* ((no-ssl (and (memq system-type '(windows-nt ms-dos))
                      (not (gnutls-available-p))))
         (proto (if no-ssl "http" "https")))
    (when no-ssl
      (warn "\
Your version of Emacs does not support SSL connections,
which is unsafe because it allows man-in-the-middle attacks.
There are two things you can do about this warning:
1. Install an Emacs version that does support SSL and be safe.
2. Remove this warning from your init file so you won't see it again."))
    ;; Comment/uncomment these two lines to enable/disable MELPA
    ;; and MELPA Stable as desired
    ;; (add-to-list 'package-archives (cons "melpa-stable" (concat proto "://stable.melpa.org/packages/")) t)
    ;; (add-to-list 'package-archives (cons "melpa" (concat proto "://melpa.org/packages/")) t)
    ;; (when (< emacs-major-version 24)
      ;; For important compatibility libraries like cl-lib
      ;; (add-to-list 'package-archives (cons "gnu" (concat proto "://elpa.gnu.org/packages/"))))))
))
    
(when (featurep 'package) (package-initialize))

;;----------------------------------------------------
;; Version Control
;;----------------------------------------------------

;; update versioned files automatically by default
(global-auto-revert-mode t)

;;----------------------------------------------------
;; KEYBINDINGS
;;----------------------------------------------------

;; define some navigation functions
(defun back-window ()
  (interactive)
  (other-window -1))

(defun switch-to-previous-buffer ()
  (interactive)
  (switch-to-buffer (other-buffer (current-buffer) 1)))

;;----------------------------------------------------
;; General
;;----------------------------------------------------

(defvar my-keys-minor-mode-map (make-keymap) "my-keys-minor-mode keymap.")

(define-key my-keys-minor-mode-map (kbd "C-o") 'other-window)
(define-key my-keys-minor-mode-map (kbd "C-u") 'back-window)
(define-key my-keys-minor-mode-map (kbd "M-o") 'switch-to-previous-buffer)
(define-key my-keys-minor-mode-map (kbd "C-'") 'comment-line)
;; (Define-key my-keys-minor-mode-map (kbd "<backtab>") 'indent-for-tab-command)
(define-key my-keys-minor-mode-map (kbd "C-c C-;") 'iedit-mode)
(define-key my-keys-minor-mode-map (kbd "C-S-k") 'copy-region-as-kill)
;; (define-key my-keys-minor-mode-map (kbd "M-v") 'clipboard-yank)
(define-key my-keys-minor-mode-map (kbd "M-c") 'clipboard-kill-region-save)

(define-minor-mode my-keys-minor-mode
  "A minor mode so that my key settings override annoying major modes."
  t " my-keys" 'my-keys-minor-mode-map)

(my-keys-minor-mode 1)

;;----------------------------------------------------
;; GUI-Specific
;;----------------------------------------------------

;; tabbar mode
(when window-system
  (define-key my-keys-minor-mode-map (kbd "M-t") 'tabbar-new-tab)
  (define-key my-keys-minor-mode-map (kbd "M-w") 'tabbar-close-tab)
  (define-key my-keys-minor-mode-map (kbd "M-1") 'tabbar-select-tab-1)
  (define-key my-keys-minor-mode-map (kbd "M-2") 'tabbar-select-tab-2)
  (define-key my-keys-minor-mode-map (kbd "M-3") 'tabbar-select-tab-3)
  (define-key my-keys-minor-mode-map (kbd "M-4") 'tabbar-select-tab-4)
  (define-key my-keys-minor-mode-map (kbd "M-5") 'tabbar-select-tab-5)
  (define-key my-keys-minor-mode-map (kbd "M-6") 'tabbar-select-tab-6)
  (define-key my-keys-minor-mode-map (kbd "M-7") 'tabbar-select-tab-7)
  (define-key my-keys-minor-mode-map (kbd "M-8") 'tabbar-select-tab-8)
  (define-key my-keys-minor-mode-map (kbd "M-9") 'tabbar-select-tab-9)
  (define-key my-keys-minor-mode-map (kbd "M-0") 'tabbar-select-tab-10)
  (define-key my-keys-minor-mode-map (kbd "C-;") 'tabbar-forward-tab)
  (define-key my-keys-minor-mode-map (kbd "C-j") 'tabbar-backward-tab))

;;----------------------------------------------------
;; THEME
;;----------------------------------------------------

;;(when window-system 
  ;;(set-face-attribute 'default nil :family "Inconsolata" :height 140)  
  ;;(setq default-frame-alist '((font . "Inconsolata-12")))
(when (featurep 'tool-bar-mode) (tool-bar-mode -1))
(when (featurep 'fringe-mode) (fringe-mode -1))
(when (featurep 'scroll-bar-mode) (scroll-bar-mode -1))
(setq load-path (cons "~/.emacs.d/packages/tabbar" load-path))
(require 'solarized-theme) 
(require 'aquamacs-tabbar)
(when (featurep 'aquamacs-tabbar) (tabbar-mode 1))
(set-default 'cursor-type 'box)
;;)

(when window-system
  (defun dark-mode ()
    (interactive)
    (require 'solarized-dark-theme)
    (custom-set-faces
     '(border ((t :foreground "#e9e2cb")))
     '(mode-line 
       ((t (:foreground "#0a2832"
                        :background "#e9e2cb"
                        :inverse-video t
                        :family "Sans"
                        :box nil))))
     '(tabbar-button ((t (:inherit tabbar-default :box nil))))
     '(tabbar-default 
       ((t (:stipple nil 
        	     :background "#0a2832" 
        	     :foreground "#0a2832" 
        	     :height 120 
        	     :width normal
        	     :family "Sans"))))
     '(tabbar-key-binding ((t (:inherit tabbar-unselected))))
     '(tabbar-selected 
       ((t (:inherit tabbar-default 
        	     :background "#0a2832" 
        	     :foreground "#e9e2cb" 
        	     :inverse-video nil 
                     :weight normal
        	     :box (:line-width 1 :style released-button)))))
     '(tabbar-selected-highlight 
       ((t (:inherit tabbar-selected
                     :foreground "#a57705"))))
     '(tabbar-selected-modified 
       ((t (:inherit tabbar-selected 
        	     :italic t))))
     '(tabbar-separator 
       ((t (:background "#0a2832" 
                        :foreground "#0a2832"))))
     '(tabbar-unselected 
       ((t (:inherit tabbar-default 
        	     :background "#0a2832" 
        	     :foreground "#465a61" 
        	     :inverse-video nil 
        	     :box nil))))
     '(tabbar-unselected-highlight 
       ((t (:inherit tabbar-unselected
                     :foreground "#a57705" 
                     :box nil))))
     '(tabbar-unselected-modified 
       ((t (:inherit tabbar-unselected 
        	     :italic t))))))

  (defun light-mode ()
    (interactive)
    (require 'solarized-light-theme)
    (custom-set-faces
     '(border ((t :foreground "#e9e2cb")))
     '(mode-line 
       ((t (:foreground "#e9e2cb"
                        :background "#0a2832"
                        :inverse-video t
                        :family "Sans"
                        :box nil))))
     '(tabbar-button ((t (:inherit tabbar-default :box nil))))
     '(tabbar-default 
       ((t (:stipple nil 
        	     :background "#e9e2cb" 
        	     :foreground "#e9e2cb" 
        	     :height 130 
        	     :width normal
        	     :family "Sans"))))
     '(tabbar-key-binding ((t (:inherit tabbar-unselected))))
     '(tabbar-selected 
       ((t (:inherit tabbar-default 
        	     :background "#e9e2cb" 
        	     :foreground "#0a2832" 
                     :weight normal
        	     :box (:line-width 2 :style released-button)
        	     :inverse-video nil))))
     '(tabbar-selected-highlight 
       ((t (:background "#e9e2cb" 
        		:foreground "#a57705"
        		:weight normal))))
     '(tabbar-selected-modified 
       ((t (:inherit tabbar-selected
        	     :weight normal
        	     :italic t))))
     '(tabbar-separator 
       ((t (:background "#e9e2cb" 
                        :foreground "#e9e2cb"))))
     '(tabbar-unselected 
       ((t (:inherit tabbar-default 
        	     :background "#e9e2cb" 
        	     :foreground "#81908f" 
        	     :inverse-video nil 
        	     :box nil))))
     '(tabbar-unselected-highlight 
       ((t (:inherit tabbar-unselected
                     :foreground "#a57705" 
        		:box nil))))
     '(tabbar-unselected-modified 
       ((t (:inherit tabbar-unselected 
        	     :italic t))))
  ))

  (define-key my-keys-minor-mode-map (kbd "C-8") 'light-mode)
  (define-key my-keys-minor-mode-map (kbd "C-9") 'dark-mode))
  

(when window-system
  (add-hook 'window-setup-hook
    (lambda()
      (dark-mode)
      (ido-mode 0)
      (set-cursor-color "red")
;;       (set-face-attribute 'default nil :family "Inconsolata" :height 140)  
;;       (setq default-frame-alist '((font . "Inconsolata-14")))
     )))

;;-------------------------------------------------------------------
;; R programming
;;-------------------------------------------------------------------

(when (featurep 'ess-mode)
  (setq arg-function-offset 4)
  (setq ess-fancy-comments 1)
  (setq ess-continued-statement-offset 4)

  (add-hook 'ess-mode-hook
            (lambda ()
              (ess-set-style 'C++ 'quiet)
              ;; Because
              ;;                                 DEF GNU BSD K&R  C++
              ;; ess-indent-level                  2   2   8   5  4
              ;; ess-continued-statement-offset    2   2   8   5  4
              ;; ess-brace-offset                  0   0  -8  -5 -4
              ;; ess-arg-function-offset           2   4   0   0  0
              ;; ess-expression-offset             4   2   8   5  4
              ;; ess-else-offset                   0   0   0   0  0
              ;; ess-close-brace-offset            0   0   0   0  0
              (add-hook 'local-write-file-hooks
                        (lambda ()
                          (ess-nuke-trailing-whitespace)))))

  (setq ess-nuke-trailing-whitespace-p t))

;;-------------------------------------------------------------------
;; Elisp Mode
;;-------------------------------------------------------------------

(add-hook 'emacs-lisp-mode-hook
	  '(lambda ()
	     (define-key emacs-lisp-mode-map "\C-c\C-c" 'eval-buffer)
	     ))

;;-------------------------------------------------------------------
;; Python Development
;;-------------------------------------------------------------------

;; Enable elpy
(elpy-enable)

;; Enable Flycheck
(when (require 'flycheck nil t)
  (setq elpy-modules (delq 'elpy-module-flymake elpy-modules))
  (add-hook 'elpy-mode-hook 'flycheck-mode))
