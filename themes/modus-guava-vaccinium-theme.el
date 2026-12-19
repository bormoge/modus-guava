;;; modus-guava-vaccinium-theme.el --- A theme inspired by blueberry colors -*- lexical-binding: t; -*-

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
;; A theme inspired by blueberry, huckleberry, cranberry, and bilberry colors.
;;
;;; Code:



(require 'modus-themes)
(require 'modus-guava)

(defconst modus-guava-vaccinium-palette-partial
  '(
    ;; Canvas & Chrome
    ;; (cursor      "#5582d7")
    (bg-main     "#1c1c26")
    (bg-dim      "#30303a")
    (bg-alt      "#303058")
    (fg-main     "#FFFFFF")
    (fg-dim      "#d7d7d7")
    (fg-info     "#91ff91")
    (fg-alt      "#9191ff")
    (fg-var      "#ff9191")
    (bg-active   "#5582d7")
    (bg-inactive "#6a7e98")
    ;; (border      "#303058")

    ;; Basic Chromatic Scale
    (red "#d7003c")
    ;; (red-warmer "#562520")
    ;; (red-cooler "#87312a")
    ;; (red-faint "#47564d")

    (green "#41aa64")
    ;; (green-warmer "#682045")
    ;; (green-cooler "#513800")
    ;; (green-faint "#5d6a5e")

    (yellow "#ffff00")
    ;; (yellow-warmer "#685a0b")
    ;; (yellow-cooler "#3d3c19")
    ;; (yellow-faint "#60584b")

    (blue "#0f5fb4")
    ;; (blue-warmer "#155c82")
    ;; (blue-cooler "#435056")
    ;; (blue-faint "#125a52")

    (magenta "#cb7cd3")
    ;; (magenta-warmer "#185c56")
    ;; (magenta-cooler "#532c46")
    ;; (magenta-faint "#556257")

    (cyan "#00c3c3")
    ;; (cyan-warmer "#3d3c19")
    ;; (cyan-cooler "#435056")
    ;; (cyan-faint "#434d47")

    ;; Panels, Diffs and Structural Highlights
    ;; (bg-red-intense "#eba9a6")
    ;; (bg-green-intense "#9bc492")
    ;; (bg-yellow-intense "#d4b677")
    ;; (bg-blue-intense "#7fc3de")
    ;; (bg-magenta-intense "#dcaad0")
    ;; (bg-cyan-intense "#7cc7b8")
    ;;
    ;; (bg-red-subtle "#dec4c2")
    ;; (bg-green-subtle "#c5dac0")
    ;; (bg-yellow-subtle "#e2d3b4")
    ;; (bg-blue-subtle "#b3c6ce")
    ;; (bg-magenta-subtle "#d8c4d2")
    ;; (bg-cyan-subtle "#bddbd4")
    ;;
    ;; (bg-added "#c3e8c3")
    ;; (bg-added-faint "#d7f2d7")
    ;; (bg-added-refine "#b1deb0")
    ;; (bg-added-fringe "#157242")
    ;; (fg-added "#0b581a")
    ;;
    ;; (bg-changed "#f0dfa8")
    ;; (bg-changed-faint "#faf0c9")
    ;; (bg-changed-refine "#e4cf94")
    ;; (bg-changed-fringe "#767628")
    ;; (fg-changed "#604609")
    ;;
    ;; (bg-removed "#eec9c9")
    ;; (bg-removed-faint "#f9dfdf")
    ;; (bg-removed-refine "#e9baba")
    ;; (bg-removed-fringe "#832630")
    ;; (fg-removed "#7b1d1c")
    ;;
    ;; (bg-mode-line-active "#5582d7")
    ;; (fg-mode-line-active "#ffffff")
    ;; (bg-completion "#b6bab2")
    ;; (bg-popup "#d6d9d3")
    ;; (bg-hover "#c1c7ba")
    ;; (bg-hover-secondary "#c1bdc7")
    ;; (bg-hl-line "#2b2b35")
    ;; (bg-paren-match "#abcbb3")
    ;; (bg-err "#ebc1c1")
    ;; (bg-warning "#ebddb0")
    ;; (bg-info "#bbe0c3")
    ;; (bg-region "#9cc5af")
    ;; (fg-line-number-inactive "#707a6e")))
    ))

(defconst modus-guava-vaccinium-palette-mappings-partial
  '(
    (err red-warmer)
    (warning yellow-warmer)
    (info fg-info)

    (fg-link blue-warmer)
    (fg-link-visited blue)
    (name blue)
    (keybind red)
    (identifier fg-alt)
    ;; (fg-prompt bg-active)

    ;; Syntax Mappings:
    (keyword green)
    (builtin blue-faint)
    (type magenta-cooler)
    (preprocessor yellow-cooler)
    (constant cyan-faint)
    (number yellow-warmer)
    (fnname blue)
    (fnname-call blue-warmer)
    (string fg-var)
    (property fg-alt)
    (variable red-warmer)
    (variable-use fg-main)
    (operator blue-cooler)
    (bracket red-faint)
    (delimiter cyan-faint)
    (comment green-faint)
    (docstring green-faint)
    (rx-backslash yellow-cooler)
    (rx-construct red)

    ;; (accent-0 blue)
    ;; (accent-1 green)
    ;; (accent-2 yellow)
    ;; (accent-3 green-warmer)
    ;;
    ;; (date-common cyan-cooler)
    ;; (date-deadline red-warmer)
    ;; (date-deadline-subtle red-faint)
    ;; (date-event fg-alt)
    ;; (date-holiday magenta-warmer)
    ;; (date-now fg-main)
    ;; (date-range fg-alt)
    ;; (date-scheduled yellow)
    ;; (date-scheduled-subtle yellow-faint)
    ;; (date-weekday cyan)
    ;; (date-weekend red-faint)
    ;;
    ;; (fg-prose-code green-cooler)
    ;; (prose-done green)
    ;; (fg-prose-macro blue-warmer)
    ;; (prose-metadata fg-dim)
    ;; (prose-metadata-value fg-alt)
    ;; (prose-table fg-alt)
    ;; (prose-table-formula err)
    ;; (prose-tag magenta-faint)
    ;; (prose-todo red-warmer)
    ;; (fg-prose-verbatim magenta-warmer)
    ;;
    ;; (mail-cite-0 blue-warmer)
    ;; (mail-cite-1 magenta-warmer)
    ;; (mail-cite-2 green-cooler)
    ;; (mail-cite-3 magenta-cooler)
    ;; (mail-part cyan-cooler)
    ;; (mail-recipient blue)
    ;; (mail-subject magenta)
    ;; (mail-other cyan)
    ;;
    ;; (bg-search-static bg-warning)
    ;; (bg-search-current bg-yellow-intense)
    ;; (bg-search-lazy bg-blue-intense)
    ;; (bg-search-replace bg-red-intense)
    ;;
    ;; (bg-search-rx-group-0 bg-magenta-intense)
    ;; (bg-search-rx-group-1 bg-green-intense)
    ;; (bg-search-rx-group-2 bg-red-subtle)
    ;; (bg-search-rx-group-3 bg-cyan-subtle)
    ;;
    ;; (bg-space-err bg-yellow-intense)
    ;;
    ;; (rainbow-0 magenta-warmer)
    ;; (rainbow-1 blue-warmer)
    ;; (rainbow-2 green-cooler)
    ;; (rainbow-3 magenta)
    ;; (rainbow-4 cyan)
    ;; (rainbow-5 yellow-cooler)
    ;; (rainbow-6 magenta-cooler)
    ;; (rainbow-7 cyan-warmer)
    ;; (rainbow-8 green-warmer)
    ))

(defcustom modus-guava-vaccinium-palette-overrides nil
  "Palette overrides for `modus-guava-vaccinium-palette'.
Entries here take precedence over both the theme palette and
`modus-themes-common-palette-overrides'.
To check the format, see `modus-themes-common-palette-overrides'."
  :group 'modus-guava
  :type '(repeat (list symbol (choice symbol string))))

(defconst modus-guava-vaccinium-palette
  (modus-themes-generate-palette
   modus-guava-vaccinium-palette-partial
   nil
   nil
   (append modus-guava-vaccinium-palette-mappings-partial modus-guava-palette-common)))

(defvar modus-guava-vaccinium-custom-faces
  '(
    `(modus-guava-visible-bell ((,c :foreground ,fg-main :background ,red-faint))))
  "Custom faces for the modus-guava-vaccinium theme.")

;;;###theme-autoload
(modus-themes-theme
 'modus-guava-vaccinium
 'modus-guava
 "A theme inspired by blueberry, huckleberry, cranberry, and bilberry colors."
 'dark
 'modus-guava-vaccinium-palette
 nil
 'modus-guava-vaccinium-palette-overrides
 'modus-guava-vaccinium-custom-faces)

(provide-theme 'modus-guava-vaccinium)

;;; modus-guava-vaccinium-theme.el ends here
