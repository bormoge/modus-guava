;;; modus-guava-test-visible-bell.el --- Test modus-guava-change-visible-bell -*- lexical-binding: t; -*-

;; Copyright (C) 2025-2026

;; Author: Geralld Borbón <geralldborbon@gmail.com>
;; Maintainer: Geralld Borbón <geralldborbon@gmail.com>
;; Created: Dec 17, 2026
;; Version: 0.1.0
;; Keywords: themes, faces, color
;; URL: http://github.com/bormoge/modus-guava
;; Package-Requires: ((emacs "28.1") (modus-themes "5.2.0"))
;; SPDX-License-Identifier: GPL-3.0-or-later

;; This program is free software; you can redistribute it and/or modify
;; it under the terms of the GNU General Public License as published by
;; the Free Software Foundation, either version 3 of the License, or
;; (at your option) any later version.

;; This program is distributed in the hope that it will be useful,
;; but WITHOUT ANY WARRANTY; without even the implied warranty of
;; MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
;; GNU General Public License for more details.

;; You should have received a copy of the GNU General Public License
;; along with this program.  If not, see <http://www.gnu.org/licenses/>.

;;; Commentary:
;;
;; Test `modus-guava-change-visible-bell'.
;;
;; Note: some deftests define `run-with-timer' as a dummy function,
;; otherwise Emacs complains with '(error "Selecting deleted buffer")'
;;
;;; Code:

(require 'ert)
(require 'cl-lib)

(package-initialize)

(load-file "../modus-guava.el")

(ert-deftest modus-guava-test-visible-bell-idle-delay ()
  (let* ((any-number 2.3)
         (modus-guava-visible-bell-idle-delay any-number)
         (test-idle-delay nil))

    (cl-letf (((symbol-function 'run-with-timer)
               (lambda (_secs _repeat _callback) nil))

              ;; Override `sit-for' function
              ((symbol-function 'sit-for)
               (lambda (secs)
                 (setq test-idle-delay secs))))

      ;; Trigger the visible bell.
      (modus-guava-change-visible-bell)

      ;; Check whether `sit-for' receives `modus-guava-visible-bell-idle-delay' as seconds.
      ;; The time passed to the sit-for function should be 2.3
      (should (= test-idle-delay any-number)))))

(ert-deftest modus-guava-test-visible-bell-hooks ()
  (let* ((test-before-change-hooks-variable nil)
         (test-after-change-hooks-variable nil)
         (test-hooks-order-list '(0))
         (modus-guava-before-change-visible-bell-hook
          (list (lambda ()
                  (setq test-before-change-hooks-variable 1)
                  (push test-before-change-hooks-variable test-hooks-order-list))))
         (modus-guava-after-change-visible-bell-hook
          (list (lambda ()
                  (setq test-after-change-hooks-variable -1)
                  (push test-after-change-hooks-variable test-hooks-order-list)))))

    (cl-letf (((symbol-function 'run-with-timer)
               (lambda (_secs _repeat _callback) nil)))

      ;; Trigger the visible bell.
      (modus-guava-change-visible-bell)

      ;; Check if the hooks trigger
      ;; The hooks should assign the above variables 1 and -1
      (should (= test-before-change-hooks-variable 1))
      (should (= test-after-change-hooks-variable -1))

      ;; Test the order of the hooks
      ;; `push' adds an element to the beginning of a list, so the order should be '(-1 1 0)
      (should (equal test-hooks-order-list '(-1 1 0))))))

(ert-deftest modus-guava-test-visible-bell-duration ()
  (let ((modus-guava-visible-bell-duration 0.8)
        (timer-delay nil))

    (cl-letf (((symbol-function 'run-with-timer)
               (lambda (secs _repeat _callback)
                 (setq timer-delay secs))))

        ;; Trigger the visible bell.
        (modus-guava-change-visible-bell)

        ;; `modus-guava-visible-bell-duration' should have been passed to `run-with-timer' as seconds ("secs").
        (should (= timer-delay 0.8)))))

(ert-deftest modus-guava-test-visible-bell-cookie-values ()
  (let ((modus-guava-visible-bell-faces-list
         '(mode-line-active tab-line))
        (removed-cookies nil)
        (timer-callback nil))

    (cl-letf (((symbol-function 'face-remap-remove-relative)
               (lambda (cookie)
                 (push cookie removed-cookies)))

              ((symbol-function 'run-with-timer)
               (lambda (_secs _repeat callback)
                 (setq timer-callback callback))))

        ;; Trigger the visible bell.
        (modus-guava-change-visible-bell)

        ;; Check if timer-callback contains a (lambda) function as its value.
        (should (functionp timer-callback))

        ;; Verify the cookies haven't yet been used by the timer.
        (should-not removed-cookies)

        ;; Simulate the timer firing.
        (funcall timer-callback)

        ;; Check the values inside removed-cookies. It should be an alist that contains the following values:
        ;; '((mode-line-active . modus-guava-visible-bell) (tab-line . modus-guava-visible-bell))
        (should (equal (nreverse removed-cookies) '((mode-line-active . modus-guava-visible-bell) (tab-line . modus-guava-visible-bell)))))))

(provide 'modus-guava-test-visible-bell)

;; End:

;;; modus-guava-test-visible-bell.el ends here
