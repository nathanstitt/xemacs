;; -*- Emacs-Lisp -*-

;;******************************************************************************
;; CC Mode
;;******************************************************************************
(defconst igt-c-style
  '((c-tab-always-indent        . t)
    (c-comment-only-line-offset . 0)
    (c-hanging-braces-alist     . ((substatement-open after)
                                   (brace-list-open)))
    (c-hanging-colons-alist     . ((member-init-intro before)
                                   (inher-intro)
                                   (case-label after)
                                   (label after)
                                   (access-label after)))
    (c-cleanup-list             . (scope-operator
                                   empty-defun-braces
                                   defun-close-semi))
    (c-offsets-alist            . ((arglist-close . c-lineup-arglist)
                                   (substatement-open . 0)
                                   (case-label        . 4)
                                   (block-open        . 0)
                                   (knr-argdecl-intro . -)))
    (c-echo-syntactic-information-p . t)
    )
  "IGT C Programming Style")

;; Customizations for all modes in CC Mode.
(defun my-c-mode-common-hook ()
  ;; add my personal style and set it for the current buffer
  (c-add-style "IGT" igt-c-style t)

  ;; Brackets offset
  (c-set-offset 'substatement-open 0)

  (brace-list-intro

   ;; offset customizations not in my-c-style
   (c-set-offset 'member-init-intro '++)
   
   ;; other customizations
   (setq tab-width 4
	 ;; this will make sure spaces are used instead of tabs
	 indent-tabs-mode nil)
   
   ;; we like auto-newline and hungry-delete
   (c-toggle-auto-hungry-state 1)
   
   ;; keybindings for all supported languages.  We can put these in
   ;; c-mode-base-map because c-mode-map, c++-mode-map, objc-mode-map,
   ;; java-mode-map, idl-mode-map, and pike-mode-map inherit from it.
   (define-key c-mode-base-map "\C-m" 'newline-and-indent)
   )

  (setq compilation-finish-function
	(lambda (buf str)
	  (if (null (string-match ".*exited abnormally.*" str))         
	      ;;no errors, make the compilation window go away in a few seconds         (progn
	      (run-at-time
	       "2 sec" nil 'delete-windows-on
	       (get-buffer-create "*compilation*"))
	    (message "No compilation errors"))
	  ;;there were errors, so jump to the first error
	  (next-error)))
  )

(add-hook 'c-mode-common-hook 'my-c-mode-common-hook)

