# BeamerikZ — Beamer + TikZ

BeamerikZ is a LaTeX class that enables to create Beamer presentations easily incorporating TikZ features.

- **Website:** https://mskrzypczak.github.io/BeamerikZ/
- **Manual:** https://mskrzypczak.github.io/BeamerikZ/files/manual.pdf
- **Download** (class, manual and examples in one folder): https://mskrzypczak.github.io/BeamerikZ/files/BeamerikZ.zip

---

## Quick start

```latex
\documentclass{beamerikz2}             % defines the document to be BeamerikZ

\begin{document}
\begin{bzFrame}                        % the only frame of that document
\bzOn{                                 % content to appear first
    \bzCenter{Welcome \beamerikz!}     % a centered text
}
\end{bzFrame}
\end{document}
```

The only file needed by the class is `beamerikz2.cls` that should be placed in the current directory
of your `*.tex` file!

```bash
# build locally (requires latexmk); the PDF lands in build/
latexmk manual.tex
# or plain pdflatex, twice (the second run fills in the number of frames):
pdflatex example.tex && pdflatex example.tex
```

## Files

```
.
├── beamerikz2.cls               # the LaTeX class
├── manual.tex                   # the manual of the class
├── example.tex                  # a commented example presentation
├── minimal.tex                  # the smallest presentation
├── template.tex                 # a starting point for your own presentation
├── logo.png                     # logo used by template.tex and manual.tex
├── upgrade.txt                  # how to upgrade from the previous version of the class
├── LICENSE                      # the license of the class (LPPL 1.3c)
├── demo.tex, presentation.tex   # further demo presentations, not part of the bundle
├── .latexmkrc                   # latexmk config (output to build/), also used by the workflow
├── site/index.html              # the website, styled by https://mskrzypczak.github.io/style.css
├── site/favicon.png             # the icon of the website
└── .github/workflows/latex.yml  # GitHub Actions: build & publish
```

## GitHub Actions

On every **push** and **pull request**:
- Builds PDFs from `manual.tex`, `example.tex`, `minimal.tex`, `template.tex` and `presentation.tex`
- Bundles the class, the manual, the examples, the logo and the license into `BeamerikZ.zip` and
  `BeamerikZ.tar.gz`
- Converts three frames of `presentation.pdf` into the pictures shown on the website
- Uploads the PDFs as build artifacts
- Publishes the website and the files to **GitHub Pages** (from `main` only)

### Badges
[![Build LaTeX](https://github.com/mskrzypczak/BeamerikZ/actions/workflows/latex.yml/badge.svg)](https://github.com/mskrzypczak/BeamerikZ/actions/workflows/latex.yml)

> In a fork, go to **Settings → Pages** and ensure “Build and deployment” is set to **GitHub Actions**.

## License

The class `beamerikz2.cls` is under the LaTeX Project Public License, version 1.3c or later — see
`LICENSE`. It is `author-maintained`: the official versions are only the ones from this repository,
and a modified version distributed by anybody else has to identify itself as modified and describe
the changes. The examples and the template (`example.tex`, `minimal.tex`, `template.tex`) are meant
to be changed: they may be used and modified without restrictions.

If you use BeamerikZ, please keep the note “Powered by BeamerikZ” on the first plain frame.
