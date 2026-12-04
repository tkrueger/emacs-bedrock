;;; Extra config: Helm chart template development  -*- lexical-binding: t; -*-

;;; Usage: Append or require this file from init.el.

;;; Contents:
;;;
;;;  - helm-ts-mode (local checkout in ~/dev/helm-ts-mode)
;;;
;;; helm-ts-mode only takes over files in a chart's templates/ directory
;;; (next to a Chart.yaml) and *.gotmpl files. Every other .yaml file still
;;; goes to yaml-ts-mode (and yaml-pro), because `helm-ts-mode-maybe' falls
;;; back to the normal mode choice.
;;;
;;; First-time setup: M-x helm-ts-install-grammars

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;
;;;   helm-ts-mode
;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(use-package helm-ts-mode
  :if (file-directory-p "~/dev/helm-ts-mode")
  :load-path "~/dev/helm-ts-mode"
  :commands (helm-ts-mode helm-ts-install-grammars helm-ts-values-menu)
  ;; helm-ls (brew install helm-ls) for functions, includes, builtins and
  ;; Kubernetes schema keys; .Values completion comes from helm-ts itself.
  :hook (helm-ts-mode . eglot-ensure)
  ;; Same entries as `helm-ts-auto-mode-entries'; listed here so the
  ;; package loads lazily, on the first matching file.
  :mode (("/templates/.*\\.\\(?:ya?ml\\|tpl\\|txt\\)\\'" . helm-ts-mode-maybe)
         ("\\.gotmpl\\'" . helm-ts-mode-maybe)))
