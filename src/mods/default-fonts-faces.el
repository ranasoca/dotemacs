;;; -*- lexical-binding: t; -*-
;;; MOD-default-fonts-faces.el --- for coding, writing and more.

;;; Commentary:
;; Sets default font faces.

;;; License:
;; THE SOFTWARE IS PROVIDED “AS IS”, WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
;; IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
;; FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL
;; THE AUTHORS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER
;; IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN
;; CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.

;;; Code:

(MOD:require-packages 'diminish
                      'fira-code-mode)


(defface MOD-pixel-face
  '((t :family "Departure Mono" :height 130))
  "Default pixel font.")

(defface MOD-retina-face
  '((t :family "Fira Code Retina" :height 140))
  "Default retina font.")

(defface MOD-serif-face
  '((t :family "EB Garamond" :height 160))
  "Default serif font.")


(MOD:eval-after-init
 (set-face-attribute 'default nil :inherit 'MOD-retina-face)

 (require 'fira-code-mode)
 (setq fira-code-mode-disabled-ligatures '("[]" "x"))  ; ligatures that we don't want
 (global-auto-composition-mode -1)

 (global-fira-code-mode +1)

 (require 'diminish)
 (diminish 'fira-code-mode))

(provide 'MOD-default-fonts-faces)

;;; MOD-default-fonts-faces.el ends here
