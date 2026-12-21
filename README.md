[![License](https://img.shields.io/badge/License-GPL--3.0--or--later-blue.svg)](https://github.com/bormoge/modus-guava)

# modus-guava
A pack of Emacs themes inspired by guavas (and other plants).

<!-- <img src="https://lh3.googleusercontent.com/d/1ZKZnxku77rHpd4gtwaHQrRSyxvEigEYD=s2000?authuser=0" width="300" height="300" alt="guava-drawing"> -->
<!-- ![guava-drawing](./img/guava-flower-drawing-2.png) -->

<!-- ### Table of Contents -->
<!-- - [Introduction](#introduction) -->
<!-- - [Installation](#installation) -->
<!-- - [Screenshots](#screenshots) -->
<!-- - [Contributions](#contributions) -->
<!-- - [Image Attributions](#image-attributions) -->
<!-- - [License](#license) -->

<div style="display: flex; align-items: center;">
<img src="https://lh3.googleusercontent.com/d/1ZKZnxku77rHpd4gtwaHQrRSyxvEigEYD=s2000?authuser=0" width="300" height="300" alt="guava-drawing" style="margin-right: 20px;">
<div>
<h3>Table of Contents</h3>
<ul>
<li><a href="#introduction">Introduction</a></li>
<li><a href="#installation">Installation</a></li>
<li><a href="#testing">Testing</a></li>
<li><a href="#screenshots">Screenshots</a></li>
<li><a href="#contributions">Contributions</a></li>
<li><a href="#image-attributions">Image Attributions</a></li>
<li><a href="#image-attributions">Acknowledgments</a></li>
<li><a href="#license">License</a></li>
</ul>
</div>
</div>

## Introduction
This package can be summerized in one sentence: *what if [guava-themes](https://github.com/bormoge/guava-themes) [**in**](https://tvtropes.org/pmwiki/pmwiki.php/JustForFun/RecycledInSpace) [**Modus**](https://github.com/protesilaos/modus-themes)?*  

The original package, [guava-themes](https://github.com/bormoge/guava-themes), was conceived as a tribute to the [guava fruit](https://en.wikipedia.org/wiki/Guava), eventually becoming a pack of themes inspired by different types of plants I found eye-catching.  

This package aims to port guava-themes to the modus-themes framework developed by [Protesilaos](https://protesilaos.com/).

Although while I do try to be accurate when porting the themes, there *will* be differences between the original and modus themes. Just keep that in mind.

## Installation
You can install **modus-guava** using **one** of the following methods: 

<details>
<summary><b>use-package</b></summary>

```elisp
(use-package modus-guava
  :vc (:url "https://github.com/bormoge/modus-guava"
            :rev :newest
            :branch "main"
            :vc-backend Git)
  :custom
  (modus-guava-visible-bell-duration 0.15)
  (modus-guava-visible-bell-idle-delay 0.0)
  (ring-bell-function #'modus-guava-change-visible-bell)
  (visible-bell t)
  :config
  (load-theme 'modus-guava-psidium t)
  )
```

</details>

## Testing
To test **modus-guava** use the following commands in your Linux terminal:

```shell
cd /path/to/modus-guava/tests
emacs --batch -l modus-guava-tests.el
```

## Screenshots
TBC

## TODO
TBD

## Contributions
Issues, pull requests, and forks are welcome.

Here is a tentative list of things to consider when contributing:


* When adding or modifying something that changes the visuals of Emacs (e.g. a face), make sure to include screenshots of the original and changed versions.
* When making a pull request, make sure the commits adhere to the [Conventional Commits](https://www.conventionalcommits.org/en/v1.0.0/) specification.
* Make sure commits are modular; one feat/fix/doc/etc at a time.  

## Image Attributions
Unless otherwise stated, all images used, linked, displayed, and/or referenced in [this repository](https://github.com/bormoge/modus-guava) were created by me [(https://github.com/bormoge)](https://github.com/bormoge) under the [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/legalcode.en) license.  

## Acknowledgments
[Protesilaos](https://protesilaos.com/) is the original author and (as of 12/17/2026) current maintainer of [modus-themes](https://github.com/protesilaos/modus-themes); if not for his contributions to the community, this project, along with many others, wouldn't exist.  

## License

SPDX-License-Identifier: GPL-3.0-or-later

This program is free software; you can redistribute it and/or modify
it under the terms of the GNU General Public License as published by
the Free Software Foundation, either version 3 of the License, or
(at your option) any later version.

This program is distributed in the hope that it will be useful,
but WITHOUT ANY WARRANTY; without even the implied warranty of
MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
GNU General Public License for more details.

You should have received a copy of the GNU General Public License
along with this program.  If not, see <https://www.gnu.org/licenses/>.
