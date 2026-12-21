#import "/content/_prelude.typ": *

#show: project.with(
  title: "cjkxspacing",
  description: "A pdfLaTeX package for controlling the spacing between Japanese and Western text.",
  date: "2026-12-15",
  start_date: "2026-12-15",
  section: "projects",
  toc: false,
  languages: ("TeX",),
  links: (
    (label: "GitHub", url: "https://github.com/rice8y/cjkxspacing"),
  ),
)

`cjkxspacing` extends #link("https://github.com/zr-tex8r/BXcjkjatype")[BXcjkjatype] with pTeX-style controls for spacing between Japanese and Western text in pdfLaTeX.

== Installation

Clone the repository and run the following command from its root:

```sh
l3build install
```

== Usage

```tex
\documentclass{article}
\usepackage[whole]{cjkxspacing}

\begin{document}
pdfLaTeXで和欧混植。
\end{document}
```

== License

This project is distributed under the LPPL-1.3c-or-later License. See #link("https://github.com/rice8y/cjkxspacing/blob/main/LICENSE")[LICENSE] for details.
