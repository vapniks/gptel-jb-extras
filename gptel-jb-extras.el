;;; gptel-jb-extras.el --- Extra functions and commands for gptel.el

;; Filename: gptel-jb-extras.el
;; Description: Extra functions and commands for gptel.el
;; Author: Joe Bloggs <vapniks@yahoo.com>
;; Maintainer: Joe Bloggs <vapniks@yahoo.com>
;; Copyleft (Ↄ) 2026, Joe Bloggs, all rites reversed.
;; Created: 2026-03-18 01:56:24
;; Version: 20260408.1325
;; Last-Updated: Wed Apr  8 13:25:56 2026
;;           By: Joe Bloggs
;;     Update #: 4
;; URL: https://github.com/vapniks/gptel-jb-extras
;; Keywords: convenience
;; Compatibility: GNU Emacs 30.1
;; Package-Requires: ((gptel "20260316.552"))
;;
;; Features that might be required by this library: cl-lib
;; 
;; 
;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;; This file is NOT part of GNU Emacs

;;; License
;;
;; This program is free software; you can redistribute it and/or modify
;; it under the terms of the GNU General Public License as published by
;; the Free Software Foundation; either version 3, or (at your option)
;; any later version.

;; This program is distributed in the hope that it will be useful,
;; but WITHOUT ANY WARRANTY; without even the implied warranty of
;; MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
;; GNU General Public License for more details.

;; You should have received a copy of the GNU General Public License
;; along with this program; see the file COPYING.
;; If not, see <http://www.gnu.org/licenses/>.
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;; Commentary: 
;; 
;; Bitcoin donations gratefully accepted: 1ArFina3Mi8UDghjarGqATeBgXRDWrsmzo
;; 
;;; Installation
;; To install:
;; 
;;  - Put the library in a directory in the emacs load path, like ~/.emacs.d/
;;  - Add (require 'gptel-jb-extras) in your ~/.emacs file
;;; Customizable Options
;; 
;;  Below is a list of customizable options:
;; 
;;    - *gptel-label-format* :
;;     Format string for labels used by  - *gptel-add-prompt-labels* :.\\
;;     default value: =Q%d) =
;; 
;; 
;;  Below is a list of customizable options:
;; 
;;    - *gptel-label-format* :
;;     Format string for labels used by  - *gptel-add-prompt-labels* :.\\
;;     default value: =Q%d) =
;;;;;;;;

;;; Commands:
;;
;; Below is a complete list of commands:
;;
;;  `gptel-set-log-level'
;;    Prompt the user to set the VALUE of `gptel-log-level'.
;;    Keybinding: M-x gptel-set-log-level
;;  `gptel-display-log'
;;    Display the *gptel-log* buffer.
;;    Keybinding: M-x gptel-display-log
;;  `gptel-display-or-set-log'
;;    Display the *gptel-log* buffer or set the value of `gptel-log-level'.
;;    Keybinding: M-x gptel-display-or-set-log
;;  `gptel-show-outline'
;;    Show an outline of prompts and org-headings in the current chat buffer.
;;    Keybinding: M-x gptel-show-outline
;;  `gptel-insert-prompt-prefix-string'
;;    Insert the prompt prefix at the start of the line.
;;    Keybinding: M-x gptel-insert-prompt-prefix-string
;;  `gptel-insert-response-prefix-string'
;;    Insert the response prefix at the start of the line.
;;    Keybinding: M-x gptel-insert-response-prefix-string
;;  `gptel-add-prompt-labels'
;;    Insert labels at the start of lines following each prompt.
;;    Keybinding: M-x gptel-add-prompt-labels
;;  `gptel-remove-prompt-labels'
;;    Remove prompt labels in the current gptel buffer that match `gptel-label-format'.
;;    Keybinding: M-x gptel-remove-prompt-labels
;;  `gptel-refactor-buffer'
;;    Rearrange Q&A pairs in the current gptel buffer per ORDER.
;;    Keybinding: M-x gptel-refactor-buffer
;;  `gptel-recalculate-bounds'
;;    Recalculate gptel response boundaries from prefix strings.
;;    Keybinding: M-x gptel-recalculate-bounds
;;  `gptel-add-outshine-comments-to-log'
;;    Add comment strings to *gptel-log* buffer that work with `outshine-mode'.
;;    Keybinding: M-x gptel-add-outshine-comments-to-log
;;  `fastgpt-query'
;;    Query Kagi FastGPT with QUERY and display the response in *FastGPT* buffer.
;;    Keybinding: C-M-S-s-f
;;  `gptel-remove-text-properties'
;;    Remove 'gptel text property from selected region in buffer.
;;    Keybinding: M-x gptel-remove-text-properties
;;
;;; Customizable Options:
;;
;; Below is a list of customizable options:
;;
;;  `gptel-label-format'
;;    Format string for labels used by `gptel-add-prompt-labels'.
;;    default = "Q%d) "

;;
;; All of the above can be customized by:
;;      M-x customize-group RET gptel-jb-extras RET
;;

;;; Installation:
;;
;; Put gptel-jb-extras.el in a directory in your load-path, e.g. ~/.emacs.d/
;; You can add a directory to your load-path with the following line in ~/.emacs
;; (add-to-list 'load-path (expand-file-name "~/elisp"))
;; where ~/elisp is the directory you want to add 
;; (you don't need to do this for ~/.emacs.d - it's added by default).
;;
;; Add the following to your ~/.emacs startup file.
;;
;; (require 'gptel-jb-extras)

;;; History:

;;; Require
(require 'org)
(require 'cl-lib)
(require 'yasnippet nil t)

;;; Code:

;; REMEMBER TODO ;;;###autoload's 

;;;###autoload
(defun gptel-set-log-level (value)
  "Prompt the user to set the VALUE of `gptel-log-level'."
  (interactive (list (ido-completing-read "Set logging level: "
					  '("No logging" "Limited" "Full"))))
  (cond ((equal value "No logging")
	 (setq gptel-log-level nil))
	((equal value "Limited")
	 (setq gptel-log-level 'info))
	((equal value "Full")
	 (setq gptel-log-level 'debug))))
;;;###autoload
(defun gptel-display-log nil
  "Display the *gptel-log* buffer."
  (interactive)
  (if (get-buffer "*gptel-log*")
      (display-buffer "*gptel-log*")
    (message "No *gptel-log* buffer found")))
;;;###autoload
(defun gptel-display-or-set-log (arg)
  "Display the *gptel-log* buffer or set the value of `gptel-log-level'.
If called with a prefix arg then prompt the user to set the value of `gptel-log-level',
otherwise display the *gptel-log* buffer."
  (interactive "P")
  (if arg
      (call-interactively 'gptel-set-log-level)
    (call-interactively 'gptel-display-log)))
;;;###autoload
(defun gptel-show-outline nil
  "Show an outline of prompts and org-headings in the current chat buffer."
  (interactive)
  (occur (concat "^\\(\\*+ .*\\|" (gptel-prompt-prefix-string) "\\)"))
  (other-window 1))
;;;###autoload
(defun gptel-insert-prompt-prefix-string nil
  "Insert the prompt prefix at the start of the line."
  (interactive)
  (beginning-of-line nil)
  (insert (gptel-prompt-prefix-string)))
;;;###autoload
(defun gptel-insert-response-prefix-string nil
  "Insert the response prefix at the start of the line."
  (interactive)
  (beginning-of-line nil)
  (insert (gptel-response-prefix-string)))
;;;###autoload
(defcustom gptel-label-format "Q%d) "
  "Format string for labels used by `gptel-add-prompt-labels'.
The labels are created by (format gptel-label-format counter), where counter counts
the user prompts from the start of the buffer, so it should contain a single %d."
  :type 'string)
;;;###autoload
(defun gptel-add-prompt-labels (&optional query start)
  "Insert labels at the start of lines following each prompt.
By default labels are created using `gptel-label-format' (which see).
When QUERY is non-nil, prompt the user at each replacement.
START is the starting number for the prompt counter (defaults to 1).
When called interactively with a prefix argument `gptel-remove-prompt-labels' will
be called instead."
  (interactive
   (when (memq 'gptel-mode local-minor-modes)
     (list (y-or-n-p "Query each replacement? ")
           (read-number "Start from: " 1))))
  (if (and current-prefix-arg
	   (called-interactively-p 'interactive))
      (call-interactively 'gptel-remove-prompt-labels)
    (if (not (memq 'gptel-mode local-minor-modes))
	(message "This is not a gptel-mode buffer.")
      (goto-char (point-min))
      (let ((counter (or start 1))
            (pattern (regexp-quote (gptel-prompt-prefix-string))))
	(while (re-search-forward pattern nil t)
	  (let* ((match (match-string 0))
		 (replacement (concat match (format gptel-label-format counter))))
            (if query
		(pcase (read-char-choice
			(format "Replace with %d? (y/n/e/!/q) " counter)
			'(?y ?n ?e ?! ?q))
		  (?y (replace-match replacement t t)
		      (setq counter (1+ counter)))
		  (?n nil)
		  (?e (let ((custom (read-string "Insert string: ")))
			(replace-match (concat match custom ") ") t t)
			(setq counter (1+ counter))))
		  (?! (replace-match replacement t t)
		      (setq counter (1+ counter) query nil))
		  (?q (goto-char (point-max))))
	      (replace-match replacement t t)
	      (setq counter (1+ counter)))))))))
;;;###autoload
(defun gptel-remove-prompt-labels (&optional query format)
  "Remove prompt labels in the current gptel buffer that match `gptel-label-format'.
If QUERY is non-nil prompt the user before removing each label."
  (interactive (when (memq 'gptel-mode local-minor-modes)
		 (list (y-or-n-p "Query each deletion? ")
		       (read-string (format "Format (default = \"%s\") " gptel-label-format)
				    nil nil gptel-label-format))))
  (if (not (memq 'gptel-mode local-minor-modes))
      (message "This is not a gptel-mode buffer.")
    (goto-char (point-min))
    (when (and query (eq major-mode 'org-mode))
      (org-fold-show-all))
    (let* ((promptprefix (regexp-quote (gptel-prompt-prefix-string)))
	   (pattern (concat promptprefix
			    "\\(" (replace-regexp-in-string
				   "%d" "[0-9]+"
				   (regexp-quote (or format gptel-label-format)))
			    "\\)")))
      (while (re-search-forward pattern nil t)
	(let ((match (match-string 1)))
          (if query
	      (pcase (read-char-choice
		      (format "Remove %s label? (y/n/!/q) " match)
		      '(?y ?n ?e ?! ?q))
		(?y (replace-match promptprefix t t))
		(?n nil)
		(?! (replace-match promptprefix t t)
                    (setq query nil))
		(?q (goto-char (point-max))))
            (replace-match promptprefix t t)))))))
;;;###autoload
(defun gptel-refactor-buffer (order &rest headers)
  "Rearrange Q&A pairs in the current gptel buffer per ORDER.
ORDER is a list of integers indicating the desired sequence of Q&A pairs.
HEADERS is a sequence of lists of cons cells (Q-NUM . TEXT).
The first list specifies depth-1 org-headers (* TEXT), the second
depth-2 (** TEXT), etc.  A Q&A pair may appear in multiple header lists;
headers are written out in depth order before the pair.
Results are displayed in a new buffer with `gptel-mode' enabled and
text properties preserved."
  (interactive
   (list (read--expression "Order (list of integers): ")))
  (let* ((bounds-alist (gptel--get-buffer-bounds))
         (response-bounds (cdr (assq 'response bounds-alist)))
         (pairs (make-hash-table :test 'eql))
         (n (length response-bounds))
         (prompt-prefix (gptel-prompt-prefix-string))
         (first-prompt-beg (save-excursion
                             (goto-char (point-min))
                             (when (search-forward prompt-prefix nil t)
			       (match-beginning 0))))
	 (curbuf (current-buffer))
         (src-mode major-mode)
         (src-settings
          (mapcar (lambda (sym) (cons sym (buffer-local-value sym curbuf)))
                  '(visual-line-mode
                    gptel-backend gptel-model gptel--system-message
                    gptel-temperature gptel-max-tokens gptel-stream
                    gptel-tools gptel--num-messages-to-send)))
         (header-map (make-hash-table :test 'eql))
         (max-depth (length headers)))
    ;; Build header lookup: Q-NUM -> list of strings (positional by depth)
    (when (> max-depth 0)
      (if (eq major-mode 'org-mode)
	  (let ((depth 1))
	    (dolist (header-list headers)
	      (dolist (entry header-list)
		(let ((q-num (car entry)))
		  (unless (gethash q-num header-map)
		    (puthash q-num (make-list max-depth nil) header-map))
		  (setf (nth (1- depth) (gethash q-num header-map)) (cdr entry))))
	      (setq depth (1+ depth))))
	(error "This is not an org-mode buffer!")))
    ;; Extract each Q&A pair with text properties preserved
    (dotimes (i n)
      (let* ((resp-end (cadr (nth i response-bounds)))
             (qa-beg (if (= i 0)
                         (or first-prompt-beg (point-min))
		       (cadr (nth (1- i) response-bounds))))
             (text (string-trim-left (buffer-substring qa-beg resp-end)))
             (q-num (if (string-match
			 (replace-regexp-in-string "%d" "\\\\([0-9]+\\\\)" gptel-label-format)
			 text)
                        (string-to-number (match-string 1 text))
		      (1+ i))))
        (puthash q-num text pairs)))
    ;; Build output buffer
    (let ((buf (get-buffer-create
		(generate-new-buffer-name
		 (concat "*" (replace-regexp-in-string
			      "^\\*\\|\\*$" "" (buffer-name curbuf))
			 "-refactored*")))))
      (with-current-buffer buf
        (let ((inhibit-read-only t))
          (erase-buffer)
          (unless (eq major-mode src-mode)
            (funcall src-mode))
          (dolist (setting src-settings)
            (if (eq (car setting) 'visual-line-mode)
                (visual-line-mode (if (cdr setting) 1 -1))
	      (set (make-local-variable (car setting)) (cdr setting))))
          (dolist (num order)
	    (let ((hs (gethash num header-map))
		  not1st)
	      (when hs
                (let ((depth 1))
                  (dolist (text hs)
		    (when text
		      (unless (or not1st (bobp)) (insert "\n"))
		      (insert (make-string depth ?*) " " text "\n")
		      (setq not1st t))
		    (setq depth (1+ depth))))))
            (let ((pair (gethash num pairs)))
	      (if pair
                  (insert pair)
                (insert (concat "[" (format gptel-label-format num) " not found]\n")))))
          (unless gptel-mode (gptel-mode 1))
          (gptel--save-state)
          (goto-char (point-min))))
      (switch-to-buffer-other-window buf))))
;;;###autoload
(defun gptel-recalculate-bounds ()
  "Recalculate gptel response boundaries from prefix strings.
Scans the buffer for prompt and response prefix strings (from
`gptel-prompt-prefix-string' and `gptel-response-prefix-string'),
clears existing gptel text properties, and reapplies them based
on the prefix positions.
When prompt and response prefixes are identical, they are assumed
to alternate starting with a user prompt.
If in an Org buffer, the properties drawer is updated via
`gptel-org--save-state'.  If `gptel-highlight-mode' is active,
response highlighting is refreshed."
  (interactive)
  (save-excursion
    (save-restriction
      (widen)
      (let* ((prompt-prefix (gptel-prompt-prefix-string))
             (response-prefix (gptel-response-prefix-string))
             (same-prefix-p (string= prompt-prefix response-prefix))
             (prompt-re
              (concat "^" (regexp-quote
                           (string-trim-left prompt-prefix "\n+"))))
             (response-re
              (concat "^" (regexp-quote
                           (string-trim-left response-prefix "\n+"))))
             (combined-re
              (if same-prefix-p prompt-re
                (concat "\\(" response-re "\\)\\|\\(" prompt-re "\\)")))
             (markers nil)
             (new-bounds nil))
        ;; Pass 1: find all prefixes and classify as prompt or response
        (goto-char (point-min))
        (if same-prefix-p
            (let ((is-response nil))
              (while (re-search-forward combined-re nil t)
                (push (list (match-beginning 0) (match-end 0)
                            (if is-response 'response 'prompt))
                      markers)
                (setq is-response (not is-response))))
          (while (re-search-forward combined-re nil t)
            (push (list (match-beginning 0) (match-end 0)
                        (if (match-beginning 1) 'response 'prompt))
                  markers)))
        (setq markers (nreverse markers))
        ;; Pass 2: response region runs from end of response prefix
        ;; to beginning of next prefix (or point-max)
        (let ((rest markers))
          (while rest
            (pcase-let ((`(,_beg ,end ,type) (pop rest)))
              (when (eq type 'response)
                (push (list end (if rest (caar rest) (point-max)))
                      new-bounds)))))
        (setq new-bounds (nreverse new-bounds))
        ;; Clear old properties and apply corrected ones
        (with-silent-modifications
          (remove-text-properties
           (point-min) (point-max)
           '(gptel nil front-sticky nil))
          (dolist (bound new-bounds)
            (add-text-properties
             (car bound) (cadr bound)
             '(gptel response front-sticky (gptel)))))
        ;; Update properties drawer in Org buffers
        (when (derived-mode-p 'org-mode)
          (gptel-org--save-state))
        ;; Refresh highlighting if gptel-highlight-mode is active
        (when (bound-and-true-p gptel-highlight-mode)
          (remove-overlays (point-min) (point-max) 'gptel-highlight t)
          (gptel-highlight--update (point-min) (point-max)))
        (message "Recalculated %d response region(s)."
                 (length new-bounds))))))
;;;###autoload
(defun gptel-add-outshine-comments-to-log nil
  "Add comment strings to *gptel-log* buffer that work with `outshine-mode'."
  (interactive)
  (if (not (equal (buffer-name) gptel--log-buffer-name))
      (error "Not in %s buffer" gptel--log-buffer-name)
    (outshine-add-headers '(("{[ \t\n\r]*\"gptel\": \"request headers\",[ \t\n\r]*\"timestamp\": \"\\([^\"]*\\)\""
			     1 "request headers [\\1]")
			    ("{[ \t\n\r]*\"gptel\": \"request body\",[ \t\n\r]*\"timestamp\": \"\\([^\"]*\\)\""
			     2 "request body [\\1]")
			    ("{\"gptel\": \"request Curl command\",[ \t\n\r]*\"timestamp\": \"\\([^\"]*\\)\""
			     2 "request curl command [\\1]")
			    ("{[ \t\n\r]*\"gptel\": \"response headers\",[ \t\n\r]*\"timestamp\": \"\\([^\"]*\\)\""
			     2 "response headers [\\1]")
			    ("{[ \t\n\r]*\"gptel\": \"response body\",[ \t\n\r]*\"timestamp\": \"\\([^\"]*\\)\""
			     2 "response body [\\1]")))
    (when (called-interactively-p 'any)
      (goto-char (point-min))
      (outline-next-visible-heading 1))))
;; NOT SURE IF THE FOLLOWING COMMAND IS REALLY NEEDED
;;;###autoload
(defun fastgpt-query (query)
  "Query Kagi FastGPT with QUERY and display the response in *FastGPT* buffer."
  (interactive "sFastGPT query: ")
  (let ((buf (get-buffer-create "*FastGPT*"))
        (backend (alist-get "Kagi" gptel--known-backends nil nil #'equal)))
    (with-current-buffer buf
      (unless (bound-and-true-p gptel-mode)
        (funcall gptel-default-mode)
        (gptel-mode 1))
      (goto-char (point-max))
      (insert (gptel-prompt-prefix-string) query "\n\n"
  	      (gptel-response-prefix-string)))
    (gptel-request query
      :backend backend :model 'fastgpt
      :buffer buf
      :callback (lambda (response info)
  		  (let* ((buf (plist-get info :buffer))
  			 (status (plist-get info :status))
  			 pos)
  		    (display-buffer buf)
                    (with-current-buffer buf
  		      (setq pos (goto-char (point-max)))
  		      (if response
                          (insert response "\n\n")
  			(insert "Error: " status "\n\n"))
  		      (let ((win (get-buffer-window buf)))
  			(when win
                          (set-window-point win pos)
                          (with-selected-window win
  			    (recenter 0)
  			    (let ((needed (+ 1 (count-screen-lines pos (point-max))))
  				  (curlines (window-body-height win))
  				  (maxlines (/ (frame-text-lines) 2)))
  			      (if (< needed maxlines)
  				  (window-resize win (- needed curlines))
  				(window-resize win (- maxlines curlines)))))))))))))

;; FIXME; make sure overlays are removed.
;;;###autoload
(defun gptel-remove-text-properties (begin end)
  "Remove 'gptel text property from selected region in buffer.
When called non-interactively BEGIN & END specify the buffer region to act on."
  (interactive "r")
  (remove-text-properties begin end '(gptel nil front-sticky nil)))

(defun gptel--dired-marked-files ()
  "Return the marked files in the current Dired buffer, or nil if none."
  (when (derived-mode-p 'dired-mode)
    (save-excursion
      (goto-char (point-min))
      (when (dired-next-marked-file 1 t)
        (dired-get-marked-files)))))

(defvar-local gptel-model-selection-regexp nil
  "Regexp limiting the models offered by `gptel-org-set-model'.
It is matched against the model name.  Nil means all models.")

(defvar-local gptel-preset-selection-regexp nil
  "Regexp limiting the presets offered by `gptel-org-set-preset'.
It is matched against the preset name.  Nil means all presets.")

(dolist (var '(gptel-model-selection-regexp gptel-preset-selection-regexp))
  (put var 'safe-local-variable (lambda (v) (or (null v) (stringp v)))))

(defun gptel--read-backend-and-model ()
  "Prompt for a gptel model.  Return a list (BACKEND-NAME MODEL-NAME).
Only models whose name matches `gptel-model-selection-regexp' are offered."
  (let* ((regexp (or gptel-model-selection-regexp ".*"))
         (choices
          (cl-loop for (name . backend) in gptel--known-backends
                   nconc (cl-loop for model in (gptel-backend-models backend)
                                  for model-name = (format "%s" model)
                                  when (string-match-p regexp model-name)
                                  collect (list (format "%s:%s" name model-name)
                                                name model-name)))))
    (unless choices
      (user-error "No models match %S" regexp))
    (let ((choice (completing-read "Model: " choices nil t)))
      (or (cdr (assoc choice choices))
          (user-error "No model selected")))))

;;;###autoload
(defun gptel-org-set-model (backend model)
  "Set GPTEL_BACKEND and GPTEL_MODEL on the current Org entry."
  (interactive (gptel--read-backend-and-model))
  (unless (derived-mode-p 'org-mode)
    (user-error "Not in an Org buffer"))
  (org-entry-put nil "GPTEL_BACKEND" backend)
  (org-entry-put nil "GPTEL_MODEL" model))

;;;###autoload
(defun gptel-org-set-preset (preset)
  "Set GPTEL_PRESET on the current Org entry.
Only presets whose name matches `gptel-preset-selection-regexp' are offered."
  (interactive
   (let* ((regexp (or gptel-preset-selection-regexp ".*"))
          (presets (cl-loop for (name . _) in gptel--known-presets
                            for pname = (format "%s" name)
                            when (string-match-p regexp pname)
                            collect pname)))
     (unless presets
       (user-error "No presets match %S" regexp))
     (list (completing-read "Preset: " presets nil t))))
  (unless (derived-mode-p 'org-mode)
    (user-error "Not in an Org buffer"))
  (when (string-empty-p preset)
    (user-error "No preset selected"))
  (org-entry-put nil "GPTEL_PRESET" preset))

;;;###autoload
(defun gptel-org-convert-oxproxion nil
  "Convert a markdown file exported from oxproxion Android app to `org-mode' format compatible with `gptel'."
  (interactive)
  (when (or (string-match "chat-[0-9]*.md" (file-name-nondirectory (buffer-file-name)))
	    (y-or-n-p "This doesn't look like an oxproxion chat file. Continue anyway?"))
    (let ((prompt (alist-get 'org-mode gptel-prompt-prefix-alist))
	  (response (alist-get 'org-mode gptel-response-prefix-alist)))
      (save-excursion
	(goto-char (point-min))
	(insert ":PROPERTIES:\n:GPTEL_PRESET: orgcompat\n:GPTEL_MODEL: "
		(symbol-name gptel-model) "\n:GPTEL_BACKEND: OpenRouter\n:END:\n")
	(while (search-forward "**👤 User:**" nil t)
	  (replace-match prompt t t))
	(goto-char (point-min))
	(while (search-forward "**🤖 Assistant:**" nil t)
	  (replace-match response t t))
	(goto-char (point-min))
	(while (re-search-forward "^ *:PROPERTIES:.*\n *:CUSTOM_ID:.*\n *:END:.*\n" nil t)
	  (replace-match "" t t))
	(goto-char (point-max))
	(when (re-search-backward "<!-- Local Variables: -->" (- (point-max) 3000) t)
	  (while (re-search-forward "<!-- .*:.* -->\n" nil t)
	    (replace-match "" t t)))
	(goto-char (point-max))
	(insert prompt "\n* file-local variables\n# Local Variables:\n# eval: (gptel-mode 1)\n# gptel-model-selection-regexp: \".*\"\n# gptel-preset-selection-regexp: \".*\"\n# gptel-org-branching-context: nil\n# End:\n")))
    (let ((orgfile (concat (file-name-sans-extension (buffer-file-name)) ".org")))
      (unless (eq major-mode 'org-mode) (org-mode))
      (unless gptel-mode (gptel-mode 1))
      (gptel-recalculate-bounds)
      (when (y-or-n-p (format "Save as %s?" orgfile))
	(write-file orgfile t)))))

(when (featurep 'yas-ido)
  (defcustom gptel-prompt-snippets-dir (file-name-concat (yas-ido-root-directory) "org-mode" "gptel")
    "Directory in which yasnippets for `gptel-mode' are stored."
    :type 'directory)
  (yas-ido-make-snippet-command 'gptel-expand-or-edit-snippet gptel-prompt-snippets-dir)
  (when (featurep 'look-dired)
    (yas-ido-make-look-command 'gptel-look-at-snippets gptel-prompt-snippets-dir)))

(defun gptel-org-block-at-point ()
  "Return the source or example block at point, or signal an error."
  (let ((el (org-element-at-point)))
    (unless (memq (org-element-type el) '(src-block example-block))
      (user-error "Point is not in a source or example block"))
    el))

(defun gptel-org-block-diff-target (el)
  "Return the value of the :diff argument on the header line of block EL.
Return nil if there is no such argument or it has no value."
  (let* ((header (org-element-property
                  (if (eq (org-element-type el) 'src-block)
                      :parameters
                    :switches)
                  el))
         (val (cdr (assq :diff (org-babel-parse-header-arguments header t)))))
    (and val (format "%s" val))))

(defun gptel-org-block-read-target ()
  "Prompt for a buffer or file to compare a block with."
  (if (eq ?b (read-char-choice "Compare with (b)uffer or (f)ile? "
                               '(?b ?f)))
      (get-buffer (read-buffer "Compare with buffer: "
                               (other-buffer (current-buffer) t) t))
    (expand-file-name
     (read-file-name "Compare with file: " nil nil t))))

;;;###autoload
(defun gptel-org-block-ediff (other)
  "Copy the source or example block at point to a new buffer and ediff it.
OTHER is what to compare the copy with: a buffer, the name of a
live buffer, or a file name.  A string that names a live buffer
is taken as that buffer; any other string is taken as a file name.

Interactively, take OTHER from a \":diff FILEORBUF\" argument on the
block's header line.  With a prefix argument, or if the block has
no such argument, prompt for a buffer or file instead."
  (interactive
   (let ((el (gptel-org-block-at-point)))
     (list (or (and (not current-prefix-arg)
                    (gptel-org-block-diff-target el))
               (gptel-org-block-read-target)))))
  (let* ((el (gptel-org-block-at-point))
         (type (org-element-type el))
         (other-buf
          (cond ((buffer-live-p other) other)
                ((not (stringp other))
                 (error "OTHER must be a live buffer, a buffer name or a file name"))
                ((get-buffer other))
                ((file-directory-p other)
                 (user-error "%s is a directory" other))
                ((file-exists-p other) (find-file-noselect other))
                (t (user-error "No buffer or file named %s" other))))
         (body (org-remove-indentation (org-element-property :value el)))
         (lang (and (eq type 'src-block) (org-element-property :language el)))
         (mode (and lang (org-src-get-lang-mode lang)))
         (copy (generate-new-buffer "*org-block*")))
    (with-current-buffer copy
      (insert body)
      (when (fboundp mode) (funcall mode))
      (goto-char (point-min)))
    (ediff-buffers copy other-buf)))

(with-eval-after-load 'org
  (define-key org-mode-map (kbd "C-c C-v y") #'gptel-org-block-ediff))

;;;###autoload
(defun gptel-org-copy-subtree-as-src-block ()
  "Copy the subtree at point to the kill ring as an Org source block.
The subtree is wrapped in \"#+BEGIN_SRC org\" and \"#+END_SRC\" lines,
and its headings and keyword lines are comma-escaped."
  (interactive)
  (let ((text (save-excursion
                (org-back-to-heading t)
                (buffer-substring-no-properties
                 (point)
                 (progn (org-end-of-subtree t t) (point))))))
    (kill-new (concat "#+BEGIN_SRC org\n"
                      (org-escape-code-in-string (org-trim text))
                      "\n#+END_SRC\n"))
    (message "Copied subtree as an Org source block")))

(defcustom gptel-org-saved-subtrees-dir "/tmp"
  "Directory in which `gptel-org-save-subtree-to-file' prompts for a file."
  :type 'directory
  :group 'org)

(defun gptel-org-subtree-file-name (title)
  "Return an Org file name made from the heading text TITLE.
Each run of characters other than letters, digits and hyphens is
replaced by a single underscore."
  (let ((base (replace-regexp-in-string
               "\\`_+\\|_+\\'" ""
               (replace-regexp-in-string "[^[:alnum:]-]+" "_"
                                         (substring-no-properties title)))))
    (concat (if (string= base "") "subtree" base) ".org")))

(defun gptel-org-read-subtree ()
  "Prompt for an Org buffer, then for a heading in that buffer.
Return a marker at the start of the chosen heading."
  (let (names)
    (dolist (buf (buffer-list))
      (when (and (not (string-prefix-p " " (buffer-name buf)))
                 (with-current-buffer buf (derived-mode-p 'org-mode)))
        (push (buffer-name buf) names)))
    (unless names
      (user-error "No Org buffers found"))
    (setq names (nreverse names))
    (let* ((default (if (member (buffer-name) names)
                        (buffer-name)
                      (car names)))
           (buf (get-buffer
                 (completing-read (format "Org buffer (default %s): " default)
                                  names nil t nil nil default)))
           candidates)
      (unless buf
        (user-error "No buffer selected"))
      (with-current-buffer buf
        (org-with-wide-buffer
         (goto-char (point-min))
         (while (re-search-forward org-outline-regexp-bol nil t)
           (push (cons
		  (let ((l 0))
		    (mapconcat (lambda (p)
				 (incf l)
				 (concat (make-string l ?*) " " p))
			       (org-get-outline-path t) "→"))
                  (line-beginning-position))
                 candidates))))
      (unless candidates
        (user-error "No headings found in buffer %s" (buffer-name buf)))
      (setq candidates (nreverse candidates))
      (let ((choice (assoc (completing-read
                            (format "Subtree in %s: " (buffer-name buf))
                            candidates nil t)
                           candidates)))
        (unless choice
          (user-error "No subtree selected"))
        (set-marker (make-marker) (cdr choice) buf)))))

(defun gptel-org-save-subtree-to-file (file &optional pom)
  "Write an Org subtree to FILE.
The subtree is the one at POM, a marker or buffer position, or
the one at point if POM is nil.

Interactively, use the subtree at point.  With a prefix argument,
prompt for a subtree in one of the live Org buffers instead.
Then prompt for FILE in `gptel-org-saved-subtrees-dir', with a file
name made from the subtree's title as the initial input.
Return a list containing FILE and POM."
  (interactive (progn
		 (unless (or current-prefix-arg (derived-mode-p 'org-mode))
		   (user-error "Not in an Org buffer"))
		 (let* ((pom (and current-prefix-arg (gptel-org-read-subtree)))
			(title (org-with-point-at pom
				 (org-link-display-format (org-get-heading t t t t)))))
		   (list (expand-file-name
			  (read-file-name "Save subtree to file: "
					  (file-name-as-directory
					   (expand-file-name gptel-org-saved-subtrees-dir))
					  nil nil
					  (gptel-org-subtree-file-name title)))
			 pom))))
  (let ((dir (file-name-directory (expand-file-name file))))
    (unless (file-directory-p dir)
      (make-directory dir t)))
  (org-with-point-at pom
    (org-back-to-heading t)
    (write-region (point)
                  (progn (org-end-of-subtree t t) (point))
                  file nil nil nil t))
  (list file pom))

;;;###autoload
(defun gptel-org-subtree-to-file-and-indirect-buffer nil
  "Run `gptel-org-save-subtree-to-file' followed by `org-tree-to-indirect-buffer' on the same subtree.
The user is prompted for an org-mode buffer and subtree, then a file to save it in, and then
an indirect buffer containing the subtree is created.
A list containing the file and subtree marker is returned.
This can be useful in yasnippets used with `gptel'."
  (interactive)
  (cl-destructuring-bind (file pom)
      (let ((current-prefix-arg t))
	(call-interactively 'gptel-org-save-subtree-to-file))
    (with-current-buffer (marker-buffer pom)
      (save-excursion
	(goto-char (marker-position pom))
	(org-tree-to-indirect-buffer)))
    (list file pom)))

(provide 'gptel-jb-extras)

;; (org-readme-sync)
;; (magit-push)

;;; gptel-jb-extras.el ends here
