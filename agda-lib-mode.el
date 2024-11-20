(defconst agda-lib-version "0.1.0")

(defvar agda-lib-font-lock-keywords
  '(("\\(^\\| \\)-- .*" . font-lock-comment-face)
    ("^\\([^ ]+:\\)" (1 font-lock-keyword-face))))

(define-derived-mode agda-lib-mode text-mode "agda-lib"
  (setq-local font-lock-defaults '(agda-lib-font-lock-keywords t t nil nil)
              comment-start "-- "
              comment-start-skip "\\(^\\| \\)-- +"
              comment-end ""
              comment-end-skip "[ \t]*\\(\\s>\\|\n\\)"))

(add-to-list 'auto-mode-alist '("\\.agda-lib\\'" . agda-lib-mode))

(provide 'agda-lib-mode)
