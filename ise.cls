% ISE reusable paper and technical-report class
% Version 0.2 -- 2026-08-28
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{ise}[2026/08/28 v0.2 ISE research paper class]

\newif\ifise@anonymous
\newif\ifise@draft
\newif\ifise@titlepending
\newif\ifise@abstractlogo
\ise@anonymousfalse
\ise@draftfalse
\ise@titlependingfalse
\ise@abstractlogofalse

\DeclareOption{anonymous}{\ise@anonymoustrue}
\DeclareOption{review}{\ise@anonymoustrue}
\DeclareOption{final}{\ise@anonymousfalse}
\DeclareOption{draft}{\ise@drafttrue\PassOptionsToClass{draft}{article}}
\DeclareOption{twocolumn}{\PassOptionsToClass{twocolumn}{article}}
\DeclareOption{onecolumn}{\PassOptionsToClass{onecolumn}{article}}
\DeclareOption{abstractlogo}{\ise@abstractlogotrue}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax

\LoadClass[10pt,a4paper]{article}

% Foundation
\RequirePackage[T1]{fontenc}
\RequirePackage[utf8]{inputenc}
\RequirePackage[english]{babel}
\RequirePackage{microtype}
\RequirePackage{ragged2e}
\RequirePackage{etoolbox}
\RequirePackage{geometry}
\geometry{
  a4paper,
  left=23mm,
  right=23mm,
  top=12mm,
  bottom=24mm,
  headheight=18mm,
  headsep=5mm,
  includehead
}

% Typography
\RequirePackage{newtxtext}
\RequirePackage{newtxmath}
\RequirePackage[scaled=0.92]{inconsolata}
\renewcommand{\familydefault}{\rmdefault}
\linespread{1.035}

% Common research-paper packages
\RequirePackage{amsmath}
\RequirePackage{bm}
\RequirePackage{booktabs}
\RequirePackage{array}
\RequirePackage{multirow}
\RequirePackage{graphicx}
\RequirePackage{xcolor}
\RequirePackage{enumitem}
\RequirePackage{caption}
\RequirePackage{subcaption}
\RequirePackage{fancyhdr}
\RequirePackage{titlesec}
\RequirePackage[most]{tcolorbox}
\RequirePackage[numbers,sort&compress]{natbib}
\RequirePackage{hyperref}
\RequirePackage[capitalise,noabbrev,nameinlink]{cleveref}

% ISE visual identity (derived from the supplied ISE icon)
\definecolor{ISEDeep}{HTML}{103B55}
\definecolor{ISEBlue}{HTML}{67AFCB}
\definecolor{ISESoftBlue}{HTML}{DCECF2}
\definecolor{ISELight}{HTML}{F2F6F7}
\definecolor{ISEInk}{HTML}{172B36}
\definecolor{ISEMuted}{HTML}{526A76}
\definecolor{ISERule}{HTML}{B8D5DF}

\hypersetup{
  colorlinks=true,
  linkcolor=ISEDeep,
  citecolor=ISEDeep,
  urlcolor=ISEDeep,
  pdfborder={0 0 0}
}

% Headings and captions
\titleformat{\section}
  {\Large\sffamily\bfseries\color{ISEDeep}}
  {\thesection}{0.65em}{}
\titleformat{\subsection}
  {\large\sffamily\bfseries\color{ISEDeep}}
  {\thesubsection}{0.65em}{}
\titleformat{\subsubsection}
  {\normalsize\sffamily\bfseries\color{ISEInk}}
  {\thesubsubsection}{0.65em}{}
\titleformat{\paragraph}[runin]
  {\normalsize\sffamily\bfseries\color{ISEInk}}
  {}{0pt}{}[.]

\titlespacing*{\section}{0pt}{2.6ex plus .5ex minus .3ex}{1.0ex}
\titlespacing*{\subsection}{0pt}{2.0ex plus .4ex minus .2ex}{0.7ex}
\titlespacing*{\subsubsection}{0pt}{1.6ex plus .3ex minus .2ex}{0.5ex}
\titlespacing*{\paragraph}{0pt}{1.2ex}{0.55em}

\DeclareCaptionFormat{ise}{%
  {\sffamily\bfseries\color{ISEDeep}#1#2}#3}
\captionsetup{
  format=ise,
  font=small,
  justification=centering,
  singlelinecheck=true
}
\captionsetup[sub]{font=small,justification=centering,singlelinecheck=true}

\setlist{nosep,leftmargin=1.6em,topsep=.45em}
\setlength{\parindent}{0pt}
\setlength{\parskip}{0.55em plus 0.1em minus 0.08em}
\setlength{\columnsep}{7mm}

% Front-matter data
\providecommand{\@shorttitle}{ISE Research}
\providecommand{\ise@abstract}{}
\providecommand{\ise@keywords}{}
\providecommand{\ise@project}{}
\providecommand{\ise@website}{}
\providecommand{\ise@logo}{assets/ise_icon.pdf}

\newcommand{\shorttitle}[1]{\gdef\@shorttitle{#1}}
\newcommand{\abstracttext}[1]{\gdef\ise@abstract{#1}}
\newcommand{\keywords}[1]{\gdef\ise@keywords{#1}}
\newcommand{\project}[1]{\gdef\ise@project{#1}}
\newcommand{\website}[1]{\gdef\ise@website{#1}}
\newcommand{\iselogo}[1]{\gdef\ise@logo{#1}}
\date{}

% Structured author and affiliation lists. Keeping this local avoids depending
% on authblk's private title-making internals.
\ExplSyntaxOn
\tl_new:N \g_ise_authors_tl
\tl_new:N \g_ise_affiliations_tl
\RenewDocumentCommand{\author}{O{}m}
  {
    \tl_if_empty:NF \g_ise_authors_tl
      { \tl_gput_right:Nn \g_ise_authors_tl {,\space} }
    \tl_gput_right:Nn \g_ise_authors_tl {#2}
    \tl_if_blank:nF {#1}
      { \tl_gput_right:Nn \g_ise_authors_tl {\textsuperscript{#1}} }
  }
\NewDocumentCommand{\affil}{O{}m}
  {
    \tl_if_empty:NF \g_ise_affiliations_tl
      { \tl_gput_right:Nn \g_ise_affiliations_tl {\quad} }
    \tl_if_blank:nF {#1}
      { \tl_gput_right:Nn \g_ise_affiliations_tl {\textsuperscript{#1}} }
    \tl_gput_right:Nn \g_ise_affiliations_tl {#2}
  }
\NewDocumentCommand{\iseprintauthors}{}
  { \tl_use:N \g_ise_authors_tl }
\NewDocumentCommand{\iseprintaffiliationsblock}{}
  {
    \tl_if_empty:NF \g_ise_affiliations_tl
      {
        \vspace{0.8mm}
        {\sffamily\footnotesize\color{ISEMuted}
          \tl_use:N \g_ise_affiliations_tl\par}
      }
  }
\ExplSyntaxOff

% Header and footer
\fancypagestyle{isefirst}{%
  \fancyhf{}
  \ifise@abstractlogo\else
    \fancyhead[L]{\raisebox{-1mm}[0pt][0pt]{%
      \includegraphics[width=30mm,trim=0 23bp 0 22bp,clip]{\ise@logo}}}
  \fi
  \fancyfoot[L]{\sffamily\scriptsize\color{ISEMuted}ISE Research}
  \fancyfoot[R]{\sffamily\scriptsize\color{ISEMuted}\thepage}
  \renewcommand{\headrulewidth}{0pt}
  \renewcommand{\footrulewidth}{0pt}
}

\fancypagestyle{ise}{%
  \fancyhf{}
  \fancyhead[L]{\sffamily\scriptsize\bfseries\color{ISEDeep}ISE Research}
  \fancyhead[R]{\sffamily\scriptsize\color{ISEMuted}\@shorttitle}
  \fancyfoot[C]{\sffamily\scriptsize\color{ISEMuted}\thepage}
  \renewcommand{\headrulewidth}{0.4pt}
  \renewcommand{\headrule}{\hbox to\headwidth{\color{ISERule}\leaders\hrule height \headrulewidth\hfill}}
  \renewcommand{\footrulewidth}{0pt}
}
\pagestyle{ise}

% Metadata rows inside the title card
\newcommand{\ise@metaitem}[2]{%
  \ifdefempty{#2}{}{%
    {\sffamily\scriptsize\bfseries\color{ISEDeep}#1}\enspace
    {\small\color{ISEMuted}#2}\par}}

\newcommand{\ise@inlineitem}[2]{%
  \ifdefempty{#2}{}{%
    {\sffamily\scriptsize\bfseries\color{ISEDeep}#1}\enspace
    {\scriptsize\color{ISEMuted}#2}}}

\newcommand{\ise@titlemetadata}{%
  \ifdefempty{\ise@keywords}{}{%
    \vspace{2.2mm}%
    {\sffamily\scriptsize\bfseries\color{ISEDeep}KEYWORDS}\enspace
    {\scriptsize\color{ISEMuted}\ise@keywords\par}}%
  \ifdefempty{\@date}{}{%
    \vspace{0.7mm}\ise@inlineitem{DATE}{\@date}\par}%
  \ifdefempty{\ise@project}{}{%
    \vspace{0.7mm}\ise@inlineitem{PROJECT}{\ise@project}\par}%
  \ifdefempty{\ise@website}{}{%
    \vspace{0.7mm}\ise@inlineitem{WEBSITE}{\ise@website}\par}}

\newtcolorbox{isetitlebox}{
    enhanced,
    colback=ISELight,
    colframe=ISELight,
    boxrule=0pt,
    arc=2.5mm,
    boxsep=0pt,
    left=7mm,
    right=7mm,
    top=6mm,
    bottom=5.5mm
}

\newcommand{\ise@titlecard}{%
  \ifise@abstractlogo\vspace*{-18mm}\fi
  \begin{isetitlebox}
    \setlength{\parskip}{0pt}
    \centering
    {\sffamily\bfseries\fontsize{20}{23.5}\selectfont\color{ISEDeep}\@title\par}
    \vspace{3mm}
    \ifise@anonymous
      {\sffamily\small\bfseries\color{ISEInk}Anonymous authors\par}
    \else
      {{\centering
        \def\And{%
          \end{tabular}\hfil\linebreak[0]\hfil
          \begin{tabular}[t]{c}\sffamily\small\bfseries\color{ISEInk}\ignorespaces}
        \def\AND{%
          \end{tabular}\hfil\linebreak[4]\hfil
          \begin{tabular}[t]{c}\sffamily\small\bfseries\color{ISEInk}\ignorespaces}
        \begin{tabular}[t]{c}\sffamily\small\bfseries\color{ISEInk}
          \iseprintauthors
        \end{tabular}\par
        \iseprintaffiliationsblock}
       \centering}
    \fi
    \vspace{2.8mm}
    \justifying
    \setlength{\parindent}{0pt}
    {\small\color{ISEInk}\setlength{\parskip}{0pt}\ise@abstract\par}
    \ifise@abstractlogo
      \vspace{1.2mm}
      \noindent
      \begin{minipage}[b]{0.77\linewidth}
        \setlength{\parskip}{0pt}\ise@titlemetadata
      \end{minipage}\hfill
      \begin{minipage}[b]{0.20\linewidth}
        \raggedleft
        \raisebox{-0.25ex}{%
          \includegraphics[width=9mm,trim=0 23bp 0 22bp,clip]{\ise@logo}}
      \end{minipage}\par
    \else
      \ise@titlemetadata
    \fi
  \end{isetitlebox}
}

\newcommand{\ise@rendertitle}{%
  \global\ise@titlependingfalse
  \thispagestyle{isefirst}
  \if@twocolumn
    \twocolumn[\ise@titlecard\vspace{5mm}]
  \else
    \ise@titlecard\vspace{4mm}
  \fi
  \begingroup
    \renewcommand\thefootnote{\fnsymbol{footnote}}
    \@thanks
  \endgroup
  \setcounter{footnote}{0}
}

% NeurIPS-compatible order:
%   \maketitle
%   \begin{abstract} ... \end{abstract}
% The rendering is delayed until the abstract body has been captured. Authors
% may still use \abstracttext{...} before \maketitle for the compact ISE API.
\renewcommand{\maketitle}{%
  \ifdefempty{\ise@abstract}
    {\global\ise@titlependingtrue}
    {\ise@rendertitle}}

\RenewDocumentEnvironment{abstract}{+b}
  {%
    \gdef\ise@abstract{#1}%
    \ifise@titlepending
      \ise@rendertitle
    \fi
  }
  {}

\newcommand{\ise@flushpendingtitle}{%
  \ifise@titlepending\ise@rendertitle\fi}
\pretocmd{\section}{\ise@flushpendingtitle}{}{}

% NeurIPS-compatible acknowledgment heading.
\providecommand{\acksection}{\section*{Acknowledgments and Disclosure of Funding}}

% Reusable callout components
\newtcolorbox{isehighlight}[1][Key result]{
  enhanced,
  breakable,
  colback=ISESoftBlue,
  colframe=ISEBlue,
  boxrule=0.5pt,
  arc=2mm,
  title={#1},
  fonttitle=\sffamily\bfseries,
  coltitle=ISEDeep
}

\newtcolorbox{isenote}[1][Note]{
  enhanced,
  breakable,
  colback=white,
  colframe=ISERule,
  boxrule=0.5pt,
  arc=2mm,
  title={#1},
  fonttitle=\sffamily\bfseries,
  coltitle=ISEDeep
}

\ifise@draft
  \overfullrule=4pt
\fi
