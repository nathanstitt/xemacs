; ------------ what version of emacs? -----------------
; true if we're under NT
(setq version-os-nt     (equal (getenv "OS") "Windows_NT"))

; true if we're under XEmacs (www.xemacs.org)
(setq version-xemacs    (string-match "XEmacs\\|Lucid" emacs-version))

; true if we're under regular emacs                              
(setq version-emacs     (not version-xemacs))

; true if we're running under anything other than a text terminal
(setq version-not-term  (not (not window-system)))

; true under regular emacs and X windows
(setq version-emacs-x   (and (not version-xemacs) (equal window-system 'x)))

(global-set-key [button3] 'popup-buffer-menu)

(setq lpr-switches '("-PHPLaser@mushroom.office.allmed.net"))

(gnuserv-start)

; get rid of those nasty dos ^M
(add-hook 'comint-output-filter-functions
	  'comint-strip-ctrl-m)
  
(setq c-basic-offset 8)

(global-set-key "\C-cc" `compile)

(setq load-path (cons "~/.xemacs/lisp" load-path))
;;(setq load-path (cons "~/.xemacs/lisp/gnus" load-path))

;; stuff for doxygen
;;(add-hook 'c-mode-common-hook 'doxymacs-mode)
;;(require 'doxymacs)
;;(defun my-doxymacs-font-lock-hook ()
;;  (if (or (eq major-mode 'c-mode) (eq major-mode 'c++-mode))
;;      (doxymacs-font-lock)))
;;(add-hook 'font-lock-mode-hook 'my-doxymacs-font-lock-hook)

;; etags
(autoload 'speedbar "speedbar")
(setq speedbar-fetch-etags-command "/usr/bin/etags"
      speedbar-fetch-etags-arguments '("-f" "-"))



(require 'defaultcontent)
(load "br-start")
(require 'php-mode)

(cond (running-xemacs
  ;;     (require 'func-menu)
       (define-key global-map 'f8 'function-menu)
;;       (add-hook 'find-file-hooks 'fume-add-menubar-entry)
       (define-key global-map "\C-cl" 'fume-list-functions)
       (define-key global-map "\C-cg" 'fume-prompt-function-goto)

       ;; The Hyperbole information manager package uses (shift button2) and
       ;; (shift button3) to provide context-sensitive mouse keys.  If you
       ;; use this next binding, it will conflict with Hyperbole's setup.
       ;; Choose another mouse key if you use Hyperbole.
       (define-key global-map '(shift button3) 'mouse-function-menu)

       ;; For descriptions of the following user-customizable variables,
       ;; type C-h v <variable>
       (setq fume-max-items 25
             fume-fn-window-position 3
             fume-auto-position-popup t
             fume-display-in-modeline-p t
             fume-menubar-menu-location "File"
             fume-buffer-name "*Function List*"
             fume-no-prompt-on-valid-default nil)
       ))



(setq auto-mode-alist '(
  ("\\.el\\'"    . emacs-lisp-mode)
  ("\\.emacs\\'" . emacs-lisp-mode)
  ("\\.c\\'"     . c++-mode)    ; use c++ even for c!
  ("\\.cc\\'"    . c++-mode)
  ("\\.cpp\\'"   . c++-mode)
  ("\\.C\\'"     . c++-mode)
  ("\\.h\\'"     . c++-mode)
  ("\\.tex\\'"   . LaTeX-mode)
  ("\\.texi"     . texinfo-mode)
  ("\\.pl\\'"    . perl-mode)
  ("\\.pl\\'"    . perl-mode)
  ("\\.inc\\'"   . php-mode)
  ("\\.php\\'"   . php-mode)
  ("\\.java\\'"  . java-mode)
  ("\\.sql\\'"   . sql-mode)
  ("\\.pm\\'"    . cperl-mode)
  ("\\.pl\\'"    . cperl-mode)
))

(autoload 'sgml-mode "psgml" "Major mode to edit SGML files." t )
(setq auto-mode-alist
  (append
  (list
    '("\\.sgm$" . sgml-mode)
    '("\\.sgml$" . sgml-mode)
    '("\\.xml$" . xml-mode)
    )
  auto-mode-alist))

;; set some psgml variables

(setq sgml-auto-activate-dtd t)
(setq sgml-omittag-transparent t)
(setq sgml-balanced-tag-edit t)
(setq sgml-auto-insert-required-elements t)
(setq sgml-live-element-indicator t)
(setq sgml-indent-step nil)

;; create faces to assign to markup categories

(make-face 'sgml-comment-face)
(make-face 'sgml-start-tag-face)
(make-face 'sgml-end-tag-face)
(make-face 'sgml-entity-face)
(make-face 'sgml-doctype-face) ; DOCTYPE data
(make-face 'sgml-ignored-face) ; data ignored by PSGML
(make-face 'sgml-ms-start-face) ; marked sections start
(make-face 'sgml-ms-end-face) ; end of marked section
(make-face 'sgml-pi-face) ; processing instructions
(make-face 'sgml-sgml-face) ; the SGML declaration
(make-face 'sgml-shortref-face) ; short references

;; view a list of available colors with the emacs-lisp command:
;;
;; list-colors-display
;;
;; please assign your own groovy colors, because these are pretty bad
(set-face-foreground 'sgml-comment-face "coral")
(set-face-background 'sgml-comment-face "cornflowerblue")
(set-face-foreground 'sgml-start-tag-face "slateblue")
;(set-face-background 'sgml-start-tag-face "cornflowerblue")
(set-face-foreground 'sgml-end-tag-face "slateblue")
;(set-face-background 'sgml-end-tag-face "cornflowerblue")
(set-face-foreground 'sgml-entity-face "lavender")
;(set-face-background 'sgml-entity-face "cornflowerblue")
(set-face-foreground 'sgml-doctype-face "coral")
;(set-face-background 'sgml-doctype-face "cornflowerblue")
(set-face-foreground 'sgml-ignored-face "cornflowerblue")
;(set-face-background 'sgml-ignored-face "cornflowerblue")
(set-face-foreground 'sgml-ms-start-face "coral")
;(set-face-background 'sgml-ms-start-face "cornflowerblue")
(set-face-foreground 'sgml-ms-end-face "coral")
;(set-face-background 'sgml-ms-end-face "cornflowerblue")
(set-face-foreground 'sgml-pi-face "coral")
;(set-face-background 'sgml-pi-face "cornflowerblue")
(set-face-foreground 'sgml-sgml-face "coral")
;(set-face-background 'sgml-sgml-face "cornflowerblue")
(set-face-foreground 'sgml-shortref-face "coral")
;(set-face-background 'sgml-shortref-face "cornflowerblue")

;; assign faces to markup categories

(setq sgml-markup-faces '
  (
  (comment . sgml-comment-face)
  (start-tag . sgml-start-tag-face)
  (end-tag . sgml-end-tag-face)
  (entity . sgml-entity-face)
  (doctype . sgml-doctype-face)
  (ignored . sgml-ignored-face)
  (ms-start . sgml-ms-start-face)
  (ms-end . sgml-ms-end-face)
  (pi . sgml-pi-face)
  (sgml . sgml-sgml-face)
  (shortref . sgml-shortref-face)
  ))

;; tell PSGML to pay attention to face settings
(setq sgml-set-face t)
;; ...done setting up psgml-mode.
;; *******************************************************************



(add-hook 'c-mode-hook (lambda () (setq c-basic-offset 4)))

(defun nathan-perl-indent ()
  (setq cperl-indent-level 4)
  (setq cperl-continued-brace-offset -4)
  (setq label-offset -4)
  (setq cperl-brace-offset 0)
  (setq cperl-continued-statement-offset 4)
  (setq cperl-set-style "K&R"))

(add-hook 'cperl-mode-hook 'nathan-perl-indent)


(cond
 ((fboundp 'turn-on-pending-delete)
  (turn-on-pending-delete))
 ((fboundp 'pending-delete-on)
  (pending-delete-on t)))






(define-key global-map [(button5)]
  '(lambda (&rest args)
    (interactive) 
    (let ((curwin (selected-window)))
      (select-window (car (mouse-pixel-position)))
      (scroll-up 3)
      (select-window curwin)
)))

(define-key global-map [(button4)]
  '(lambda (&rest args)
    (interactive) 
    (let ((curwin (selected-window)))
      (select-window (car (mouse-pixel-position)))
      (scroll-down 3)
      (select-window curwin)
)))

(add-hook 'sql-mode-hook 'turn-on-font-lock)
(add-hook 'c++-mode-hook 'turn-on-font-lock)
(add-hook 'cperl-mode-hook 'turn-on-font-lock)

;; instead of making a backup of file a.b as ~a.b in the same directory,
;; create it in ~/bak as a.b
(defun make-backup-file-name (file)
  (concat (getenv "HOME") "/bak/" (file-name-nondirectory file)))
; ---------------- portable mark functions ---------------  
(defun is-mark-active ()
  "True if the selection is displayed."
  (cond
    (version-emacs
      mark-active)           ; (mark) causes error if inactive under regular emacs
    (version-xemacs
      (not (not (mark))))    ; but nil with xemacs, and mark-active doesn't exist
    ('t nil)
  ))

(defun turn-off-mark ()
  "Turn off the mark selection."
  (cond
    (version-emacs
      (setq mark-active nil))
    (version-xemacs
      (zmacs-deactivate-region))
    ('t nil)
  ))

(defun turn-on-mark ()
  "Turn on the mark selection, with mark equal to cursor."
  (cond
    (version-emacs
      (set-mark (point)))
    (version-xemacs
      (set-mark (point))
      (zmacs-activate-region))
    ('t nil)
  ))

; ------------------ copy and paste -------------------------------
; relevant fns
;   x-get-selection: X selection -> string
;   x-own-selection: string -> X clipboard
;   insert-string: string -> buffer

; copy to *both* emacs clipboard and X clipboard
; (xemacs doesn't do this by default!!)
(defun my-copy-cmd ()
  "Copy currently selected region to clipboard."
  (interactive)
  (if (not (is-mark-active))
    (princ "Nothing is selected.")
    (cond
      (version-emacs
        (let ((p (point)) (m (mark)))
          (if (> p m)
            (kill-ring-save m p)
            (kill-ring-save p m)
          )))
      (version-xemacs
        ; grab selection since we'll need it in a moment, and
        ; copy-primary-selection clobbers mark
        (let ((selString (buffer-substring (mark) (point))))
          ; make selection available within XEmacs
          (copy-primary-selection)

          ; make it available to other programs
          ;(x-own-selection selString)     ; this is very flaky
          (x-store-cutbuffer selString)    ; appears to work

        ))
    )
  ))


(defun my-paste-cmd ()
  "Insert contents of clipboard."
  (interactive)
  (cond
    (version-emacs
      (yank))
    (version-xemacs
      ; get X selection and insert it
      ;(insert-string (x-get-selection))   ; flaky
      (insert-string (x-get-cutbuffer))    ; works?
    )
  ))


(defun my-cut-cmd ()
  "Remove selected text, copying it to the clipboard."
  (interactive)
  (if (not (is-mark-active))
    (princ "Nothing is selected.")

    ; grab text's extent
    (let ((m (mark)) (p (point)))
      ; do normal copy command
      (my-copy-cmd)
      
      ; and then delete the text from the buffer
      (delete-named-text m p)      ; defined below
    )
  )
)

; ----------------- shift-move to select text --------------------------
; turn on transient mark mode (that is, we highlight the selected text)
(if (not version-xemacs)       ; it's already the default in XEmacs, and
    (transient-mark-mode 't))  ; they didn't see fit to include the fn for compat.

; I found about this by reading pc-select.el, which turns out to implement
; a great deal of what I already did below.. however, my code is much
; smaller (owing to macro usage), so I'll keep mine, thanks!
(if (not version-xemacs)       ; TODO: xemacs doesn't support this.. ?
    (delete-selection-mode 1))


; passing a cursor-movement fn returns a fn that will turn on the region
; highlighting if it is off, and then exec the cursor-movement
; apparently this finally works!
(defmacro make-extend-region-fn (func)
  "template for extend-region functions"
  `(lambda ()
    "extend region and move cursor"
    (interactive)
    (if (not (is-mark-active))
        (turn-on-mark))
    ,func
    (if version-xemacs
      (setq zmacs-region-stays t))     ; so the region doesn't de-select
   ))

; arg.. why doesn't this work?
;(global-set-key "?\S-?\C-a" 'nonexist)

; shift-cursor keys: create and extend the selected region
(global-set-key [(shift left)] (make-extend-region-fn (left-backward-char)))
(global-set-key [(shift right)] (make-extend-region-fn (forward-char)))
;(global-set-key [(shift up)] (iso-col-cursor-move (funcall (make-extend-region-fn (previous-line 1)))))
;(global-set-key [(shift down)] (iso-col-cursor-move (funcall (make-extend-region-fn (next-line 1)))))
(global-set-key [(shift up)] (make-extend-region-fn (previous-line 1)))
(global-set-key [(shift down)] (make-extend-region-fn (next-line 1)))
(global-set-key [(shift home)] (make-extend-region-fn (beginning-of-line)))
(global-set-key [(shift end)] (make-extend-region-fn (end-of-line)))
;(global-set-key [(shift prior)] (iso-col-cursor-move (funcall (make-extend-region-fn (scroll-down)))))
;(global-set-key [(shift next)] (iso-col-cursor-move (funcall (make-extend-region-fn (scroll-up)))))
(global-set-key [(shift prior)] (make-extend-region-fn (scroll-down)))
(global-set-key [(shift next)] (make-extend-region-fn (scroll-up)))
(global-set-key [(shift control prior)] (make-extend-region-fn (beginning-of-buffer)))
(global-set-key [(shift control next)] (make-extend-region-fn (end-of-buffer)))
