;;; -*- lexical-binding: t; -*-
;;; MOD-sysdev.el --- Enhanced system development experience.
;;; Commentary:
;; Refinements of the system development experience.

;;; License:
;; THE SOFTWARE IS PROVIDED “AS IS”, WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
;; IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
;; FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL
;; THE AUTHORS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER
;; IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN
;; CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.

;;; Code:

(MOD:require-packages 'auctex)

(defun MOD:--tex-mod-defaults ()
  "Enable defaults in TeX mode buffers."
  (auto-fill-mode 1)
  (visual-fill-column-mode 1)
  (visual-line-mode 1)
  (flyspell-mode 1)
  (reftex-mode 1)
  (variable-pitch-mode 1)

  (face-remap-add-relative 'variable-pitch :family "Georgia" :height 145)
  (face-remap-add-relative 'font-latex-sedate-face :inherit 'fixed-pitch)
  (face-remap-add-relative 'font-latex-math-face :inherit 'fixed-pitch)
  (face-remap-add-relative 'font-lock-comment-face :inherit 'fixed-pitch))

(MOD:eval-after-init
 (require 'eglot)
 (require 'project)

 (with-eval-after-load 'latex
  (setq TeX-auto-save t)
  (setq TeX-parse-self t)
  (setq-default TeX-master nil)
  (setq TeX-view-program-selection '((output-pdf "Preview.app"))))

 (add-hook 'TeX-mode-hook 'MOD:--tex-mod-defaults))

(provide 'MOD-sysdev)
;;; MOD-sysdev.el ends here
