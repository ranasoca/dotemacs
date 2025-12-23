;;; MOD-colour-theme-nord.el --- Colour theme nord.

;;; Commentary:
;; Dark Emacs colour theme.

;;; License:
;; THE SOFTWARE IS PROVIDED “AS IS”, WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
;; IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
;; FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL
;; THE AUTHORS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER
;; IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN
;; CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.

;;; Code:

(MOD:require-packages 'nord)

(MOD:eval-after-init
 (add-to-list 'custom-theme-load-path
              (expand-file-name "el-get/nord-theme" user-emacs-directory))

 (load-theme 'nord t))

(provide 'MOD-colour-theme-nord)

;;; MOD-colour-theme-nord.el ends here
