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
(MOD:require-packages 'markdown-mode
                      'ox-hugo)

(defun MOD--hugo-serif-font-setup ()
  "Enable serif typography only for files inside the Hugo project directory."
  (when (and buffer-file-name
             (string-prefix-p (expand-file-name "~/Projects/www")
                              (expand-file-name buffer-file-name)))
    (variable-pitch-mode 1)
    (face-remap-add-relative 'variable-pitch :family "Georgia" :height 145)
    (face-remap-add-relative 'org-block :inherit 'fixed-pitch)
    (face-remap-add-relative 'org-code :inherit 'fixed-pitch)
    (face-remap-add-relative 'org-table :inherit 'fixed-pitch)
    (face-remap-add-relative 'org-meta-line :inherit 'fixed-pitch)
    (face-remap-add-relative 'org-property-value :inherit 'fixed-pitch)
    (face-remap-add-relative 'org-special-keyword :inherit 'fixed-pitch)
    (setq-local org-hide-emphasis-markers t)))

(MOD:eval-after-init
 (require 'markdown-mode)
 (autoload 'markdown-mode "markdown-mode"
   "Major mode for editing Markdown files" t)
 (add-to-list 'auto-mode-alist
              '("\\.\\(?:md\\|markdown\\|mdown\\)\\'" . markdown-mode))

 (autoload 'gfm-mode "markdown-mode"
   "Major mode for editing GitHub Flavored Markdown files" t)
 (add-to-list 'auto-mode-alist '("README\\.md\\'" . gfm-mode))

 (with-eval-after-load 'markdown-mode
   (define-key markdown-mode-map (kbd "C-c C-e") #'markdown-do))

 (require 'map)
 (require 'ox-hugo)
 (add-hook 'org-mode-hook #'MOD--hugo-serif-font-setup))

(provide 'MOD-editor-happywriting)
;;; MOD-editor-happywriting.el ends here
