;;; -*- lexical-binding: t; -*-
;;; MOD-editor-happywriting.el --- Enhanced writing experience.
;;; Commentary:
;; Refinements of the writing experience.

;;; License:
;; THE SOFTWARE IS PROVIDED “AS IS”, WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
;; IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
;; FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL
;; THE AUTHORS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER
;; IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN
;; CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.

;;; Code:
(MOD:require-packages 'auctex
                      'markdown-mode
                      'ox-hugo
                      'posframe)

(defun MOD--with-happy-writing ()
  "Disable whitespace markers and line numbers after all global mode hooks finish."
  (run-at-time
   0 nil
   (lambda (buf)
     (when (buffer-live-p buf)
       (with-current-buffer buf
         (when (bound-and-true-p whitespace-mode)
           (whitespace-mode -1))
         (when (bound-and-true-p display-line-numbers-mode)
           (display-line-numbers-mode -1))
         (when (bound-and-true-p linum-mode)
           (linum-mode -1)))))
   (current-buffer)))

(defun MOD--org-mode-init ()
  "Configure Serif prose for Org mode."
  (MOD--with-happy-writing)
  (face-remap-add-relative 'variable-pitch 'MOD-serif-face)
  (variable-pitch-mode 1)
  (visual-line-mode 1)
  (setq-local line-spacing 0.24)
  (setq-local left-margin-width 16)
  (setq-local right-margin-width 0)
  (face-remap-add-relative 'vertical-border
                           :foreground (face-background 'default nil t))
  (set-window-buffer nil (current-buffer))
  (dolist (face '(org-block
                  org-code
                  org-table
                  org-meta-line
                  org-property-value
                  org-special-keyword))
    (when (facep face)
      (face-remap-add-relative face :inherit 'fixed-pitch)))
  (setq-local org-hide-emphasis-markers t))

(defun MOD--gfm-mode-init ()
  "Configure sans-serif prose, monospace code/frontmatter, and clean UI for GFM."
  (MOD--with-happy-writing)
  (variable-pitch-mode 1)
  (face-remap-add-relative 'variable-pitch 'MOD-pixel-face)
  (setq-local line-spacing 0.2)
  (setq-local left-margin-width 8)
  (setq-local right-margin-width 0)
  (face-remap-add-relative 'vertical-border
                           :foreground (face-background 'default nil t))
  (dolist (face '(markdown-code-face
                  markdown-inline-code-face
                  markdown-pre-face
                  markdown-metadata-key-face
                  markdown-metadata-value-face
                  markdown-math-face))
    (when (facep face)
      (face-remap-add-relative face :inherit 'fixed-pitch))))

(defun MOD--toggle-gfm-view ()
  "Toggle between `gfm-mode' (edit) and `gfm-view-mode' (read-only preview)."
  (interactive)
  (if (derived-mode-p 'gfm-view-mode)
      (gfm-mode)
    (gfm-view-mode)))

(defun MOD--tex-mode-init ()
  "Keep strictly monospace font and clean UI for LaTeX buffers."
  (MOD--with-happy-writing)
  (when (bound-and-true-p variable-pitch-mode)
    (variable-pitch-mode -1)))

(MOD:eval-after-init
 (require 'markdown-mode)

 (setq markdown-hide-markup nil)

 (add-to-list 'auto-mode-alist
              '("\\.\\(?:md\\|markdown\\|mdown\\)\\'" . gfm-mode))

 (setq major-mode-remap-alist
       (assq-delete-all 'markdown-mode major-mode-remap-alist))
 (add-to-list 'major-mode-remap-alist '(markdown-mode . gfm-mode))

 (with-eval-after-load 'markdown-mode
   (define-key markdown-mode-map (kbd "C-c C-e") #'markdown-do)
   (define-key gfm-mode-map (kbd "C-c C-e") #'markdown-do)
   (define-key gfm-mode-map (kbd "C-c C-v") #'MOD--toggle-gfm-view)
   (define-key gfm-view-mode-map (kbd "C-c C-v") #'MOD--toggle-gfm-view))

 (dolist (hook '(gfm-mode-hook
                 markdown-mode-hook))
   (add-hook hook #'MOD--gfm-mode-init))



 (require 'map)
 (require 'ox-hugo)

 (add-hook 'org-mode-hook #'MOD--org-mode-init)


 (require 'eglot)
 (require 'project)

(with-eval-after-load 'latex
  (setq TeX-auto-save t)
  (setq TeX-parse-self t)
  (setq-default TeX-master nil)
  (setq TeX-view-program-selection '((output-pdf "Skim")))
  ;; Automatically refresh the PDF buffer inside Emacs after compiling
  (add-hook 'TeX-after-compilation-finished-functions #'TeX-revert-document-buffer))


 (dolist (hook '(tex-mode-hook
                 TeX-mode-hook
                 latex-mode-hook
                 LaTeX-mode-hook))
   (add-hook hook #'MOD--tex-mode-init)))

(provide 'MOD-editor-happywriting)
;;; MOD-editor-happywriting.el ends here
