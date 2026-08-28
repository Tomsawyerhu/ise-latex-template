# ISE LaTeX Template (ISE论文latex模版)

An original, reusable LaTeX class for ISE research papers and technical
reports. The first-page layout combines a compact title/abstract information
card with the supplied ISE identity mark in the upper-left header.

## Quick start

```latex
\documentclass[final]{ise}
\title{Paper title}
\author{%
  Author One \\
  ISE Research
  \And
  Author Two \\
  ISE Research
}

% The following four fields are all optional.
\keywords{keyword one, keyword two}
\date{August 28, 2026}
\project{Project name}
\website{\url{https://example.org/project}}

\begin{document}
\maketitle
\begin{abstract}
Abstract text.
\end{abstract}
\section{Introduction}
Paper text.
\end{document}
```

Compile the included demo with:

```bash
make demo
```

Supported initial options are `final`, `review`/`anonymous`, `draft`,
`onecolumn`, `twocolumn`, and `abstractlogo`.

Use `\documentclass[final,abstractlogo]{ise}` to move the ISE mark from the
upper-left header into the lower-right corner of the abstract card. The logo is
bottom-aligned with the final metadata line; the default mode keeps the logo in
the header.

The title card centers the title and author block, then presents the abstract
without a separate heading. `\keywords`, `\date`, `\project`, and `\website`
are omitted automatically when their commands are not supplied.

## NeurIPS command compatibility

The front-matter order used by the official NeurIPS template works directly:
`\title`, one `\author` block with `\\`, `\And`, or `\AND`, followed by
`\maketitle` and the standard `abstract` environment. Standard commands such
as `\thanks`, `\section`, `\appendix`, `\bibliographystyle`, and
`\bibliography` are also supported. `\acksection` produces the NeurIPS-style
acknowledgment heading.

For existing ISE documents, the structured `\author[1]{...}` plus
`\affil[1]{...}` form and the preamble command `\abstracttext{...}` remain
available.

The editable source is `assets/ise_icon.svg`. The Makefile uses
`rsvg-convert` to create the same-name vector PDF consumed by pdfLaTeX; no
raster image is introduced. This is the portable PDF workflow for an SVG asset.
