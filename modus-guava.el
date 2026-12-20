;;; modus-guava.el --- A pack of plant-inspired themes, built using modus-themes -*- lexical-binding: t; -*-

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
;; A pack of plant-inspired themes for GNU Emacs, built using modus-themes.
;;
;;; Code:

(require 'face-remap)
(require 'cl-lib)
(require 'subr-x)
(require 'modus-themes)

(unless (version<= "28.1" emacs-version)
  (error "A version of Emacs equal or superior to 28.1 is required"))

(defgroup modus-guava nil
  "Options for modus-guava.
The theme has to be reloaded after changing anything in this group."
  :prefix "modus-guava-"
  :group 'faces)

(defface modus-guava-visible-bell
  '((t (:foreground "#FFFFFF" :background "#808080")))
  "Face used on `modus-guava-change-visible-bell' as a replacement for `visible-bell'."
  :group 'modus-guava)

(defcustom modus-guava-visible-bell-idle-delay 0.0
  "Number of seconds to wait before displaying `modus-guava-visible-bell'.

If this variable is set to 0.0, display `modus-guava-visible-bell' without any delay."
  :group 'modus-guava
  :type 'float)

(defcustom modus-guava-visible-bell-duration 0.15
  "Number of seconds used to display `modus-guava-visible-bell'.

If this variable is set to 0.0, the function `modus-guava-change-visible-bell'
is still called but does not display `modus-guava-visible-bell'."
  :group 'modus-guava
  :type 'float)

(defcustom modus-guava-visible-bell-faces-list (if (>= emacs-major-version 29) '(mode-line-active) '(mode-line))
  "List of faces modified when `modus-guava-change-visible-bell' is called.

By default, this variable contains either `mode-line-active' if
`emacs-major-version' is equal or above 29, or `mode-line' if it's below 29.

If this variable is set to nil, the function `modus-guava-change-visible-bell'
is still called but does not display `modus-guava-visible-bell'."
  :group 'modus-guava
  :type '(repeat symbol))

(defcustom modus-guava-before-change-visible-bell-hook nil
  "Hook that is run before displaying `modus-guava-visible-bell'."
  :group 'modus-guava
  :type 'hook)

(defcustom modus-guava-after-change-visible-bell-hook nil
  "Hook that is run after displaying `modus-guava-visible-bell'."
  :group 'modus-guava
  :type 'hook)



;; Henrik Lissner / Doom Emacs are the original authors of `doom-themes-visual-bell-fn'
;; As per the MIT license, here is the original copyright and permission notice of `doom-themes-ext-visual-bell.el'

;; Copyright (c) 2016-2024 Henrik Lissner.

;; Permission is hereby granted, free of charge, to any person obtaining
;; a copy of this software and associated documentation files (the
;; "Software"), to deal in the Software without restriction, including
;; without limitation the rights to use, copy, modify, merge, publish,
;; distribute, sublicense, and/or sell copies of the Software, and to
;; permit persons to whom the Software is furnished to do so, subject to
;; the following conditions:

;; The above copyright notice and this permission notice shall be
;; included in all copies or substantial portions of the Software.

(defun modus-guava-change-visible-bell ()
  "Replace the `visible-bell' blink.
Set `ring-bell-function' with this function as its value to use it.

The value of `modus-guava-visible-bell-faces-list' will determine which faces
will blink when this function is called."
  (run-hooks 'modus-guava-before-change-visible-bell-hook)
  (sit-for modus-guava-visible-bell-idle-delay)
  (let* ((buf (current-buffer))
         (faces modus-guava-visible-bell-faces-list)
         (cookies (mapcar (lambda (face)
                            (when (facep face)
                              (face-remap-add-relative face 'modus-guava-visible-bell)))
                          faces)))
    (force-mode-line-update)
    (run-with-timer modus-guava-visible-bell-duration nil
                    (lambda ()
                      (with-current-buffer buf
                        (mapc #'face-remap-remove-relative cookies)
                        (force-mode-line-update)))))
  (run-hooks 'modus-guava-after-change-visible-bell-hook))



(defconst modus-guava-palette-common
  '((fringe unspecified)
    (property variable)
    (fg-region unspecified)

    (bg-diff-context bg-dim)

    (bg-tab-bar bg-main)
    (bg-tab-current bg-active)
    (bg-tab-other bg-alt)

    (cursor bg-active)
    (fg-prompt bg-active)
    (border bg-active)

    (fg-link-symbolic fg-alt)
    (underline-link border)
    (underline-link-visited border)
    (underline-link-symbolic border)

    (border-mode-line-active border)
    (bg-mode-line-inactive bg-alt)
    (fg-mode-line-inactive fg-dim)
    (border-mode-line-inactive border)

    (bg-line-number-active unspecified)
    (fg-line-number-active accent-0)
    (bg-line-number-inactive unspecified)

    (bg-prominent-err bg-err)
    (bg-prominent-warning bg-warning)
    (bg-prominent-note bg-info)
    (fg-prominent-err err)
    (fg-prominent-warning warning)
    (fg-prominent-note info)

    (bg-added-fringe bg-info)
    (bg-changed-fringe bg-warning)
    (bg-removed-fringe bg-err)

    (bg-space unspecified)
    (fg-space border)

    (bg-active-argument bg-warning)
    (fg-active-argument warning)
    (bg-active-value bg-info)
    (fg-active-value info)

    (bg-mark-delete bg-err)
    (fg-mark-delete err)
    (bg-mark-select bg-info)
    (fg-mark-select info)
    (bg-mark-other bg-warning)
    (fg-mark-other warning)

    (fg-search-current fg-main)
    (fg-search-lazy fg-main)
    (fg-search-static fg-main)
    (fg-search-replace fg-main)

    (fg-search-rx-group-0 fg-main)
    (fg-search-rx-group-1 fg-main)
    (fg-search-rx-group-2 fg-main)
    (fg-search-rx-group-3 fg-main)

    (fg-completion-match-0 accent-0)
    (fg-completion-match-1 accent-1)
    (fg-completion-match-2 accent-2)
    (fg-completion-match-3 accent-3)

    (fg-heading-0 rainbow-0)
    (fg-heading-1 rainbow-1)
    (fg-heading-2 rainbow-2)
    (fg-heading-3 rainbow-3)
    (fg-heading-4 rainbow-4)
    (fg-heading-5 rainbow-5)
    (fg-heading-6 rainbow-6)
    (fg-heading-7 rainbow-7)
    (fg-heading-8 rainbow-8))
  "Common palette mappings for the modus-guava themes.")



;;;###autoload
(when load-file-name
  (let* ((base (file-name-directory load-file-name))
         (dir (expand-file-name "themes/" base))
         (base-or-dir (or (and (file-directory-p dir) dir)
                          base)))
    (unless (file-equal-p base-or-dir (expand-file-name "themes/" data-directory))
      (add-to-list 'custom-theme-load-path base-or-dir))))

(provide 'modus-guava)

;; Local Variables:
;; no-byte-compile: t
;; End:

;;; modus-guava.el ends here
