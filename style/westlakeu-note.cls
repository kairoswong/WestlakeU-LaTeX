\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{westlakeu-note}[2026-12-27 v1.0.4 WestlakeU Note]

\DeclareOption{verbose}{\PassOptionsToPackage{verbose}{westlakeu}}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax
\LoadClass{article}
\RequirePackage{westlakeu}
\RequirePackage{geometry}
\RequirePackage{amsmath}
\RequirePackage{amsthm}
\RequirePackage{eso-pic}

% Page layout and section headings.
\geometry{marginparwidth=17mm,left=28mm,right=28mm,
  top=24mm,bottom=24mm,footskip=12mm}
\linespread{1.12}
\setlength{\parindent}{0pt}
\setlength{\parskip}{5pt plus 1pt}
\setcounter{tocdepth}{1}

\renewcommand{\section}{%
  \@startsection{section}{1}{\z@}%
    {-2.6ex plus -0.8ex minus -0.2ex}{0.8ex}%
    {\normalfont\Large\sffamily\bfseries\color{wl-primary}}%
}
\renewcommand{\subsection}{%
  \@startsection{subsection}{2}{\z@}%
    {-2ex plus -0.6ex minus -0.2ex}{0.5ex}%
    {\normalfont\large\sffamily\bfseries}%
}

\def\ps@wlnote{%
  \let\@oddhead\@empty
  \let\@evenhead\@empty
  \def\@oddfoot{\hfil\normalfont\small\sffamily
    \color{wl-foreground!72!wl-background}\thepage}%
  \let\@evenfoot\@oddfoot
}
\pagestyle{wlnote}

\AtBeginDocument{%
  \pagecolor{wl-background}%
  \color{wl-foreground}%
  % Resolve the stored values before hyperref converts their TeX commands.
  \edef\wl@note@title{\wlvalue{info/title}}%
  \edef\wl@note@author{\wlvalue{info/name}}%
  \hypersetup{allcolors=wl-primary,
    pdftitle={\wl@note@title},pdfauthor={\wl@note@author}}%
  % Keep the shared listing style and adapt its colours for dark and print.
  \edef\wl@note@theme{\wlvalue{style/theme}}%
  \ifdefstring{\wl@note@theme}{light}{}{%
    \lstset{backgroundcolor=\color{wl-primarybody},
      basicstyle=\ttfamily\footnotesize\color{wl-foreground},
      commentstyle=\color{wl-foreground!75!wl-background},
      keywordstyle=\bfseries\color{wl-primary},
      numberstyle=\tiny\color{wl-foreground!75!wl-background},
      stringstyle=\color{wl-primary}}%
  }%
}
% LaTeX resets the foreground when it opens a figure or table.
\AddToHook{cmd/@floatboxreset/after}{\color{wl-foreground}}

% Place a prepared vector cover on one page.
\newcommand{\wl@note@cover}[2]{%
  \clearpage
  \thispagestyle{empty}%
  \AddToShipoutPictureBG*{%
    \AtPageLowerLeft{%
      \includegraphics[width=\paperwidth,height=\paperheight]{#1}}}%
  \AddToShipoutPictureFG*{#2}%
  \null
  \clearpage
}

\newsavebox{\wl@note@label}
\renewcommand{\maketitle}{%
  \sbox{\wl@note@label}{%
    \begin{minipage}{.42\paperwidth}
      \raggedright\sffamily
      \color{wl-primary}%
      {\fontsize{32}{36}\selectfont\bfseries\wlvalue{info/title}\par}%
      \vspace{3mm}%
      {\Large\wlvalue{info/subtitle}\par}%
      \vspace{8mm}%
      {\color{wl-accent}\rule{13mm}{1.6pt}\par}%
      \vspace{3mm}%
      {\color{black!72}\wlvalue{info/name}\quad\wlvalue{info/date}\par}%
    \end{minipage}%
  }%
  \pagenumbering{roman}%
  \wl@note@cover{figures/cover-front.pdf}{%
    \AtPageLowerLeft{%
      \put(\LenToUnit{.57\paperwidth},\LenToUnit{.335\paperheight}){%
        \makebox(0,0)[tl]{\usebox{\wl@note@label}}}}%
  }%
  \pagenumbering{arabic}%
}

\newcommand{\makebackcover}{%
  \clearpage
  \wl@note@cover{figures/cover-back.pdf}{%
    \AtPageLowerLeft{%
      \put(\LenToUnit{.12\paperwidth},\LenToUnit{.88\paperheight}){%
        \makebox(0,0)[bl]{\sffamily\small\itshape\color{wl-primary}
          \wlvalue{info/school}}}}%
  }%
}

% Theorem and study-aid environments.
\newtheoremstyle{wlnote}{8pt}{8pt}{\normalfont}{}%
  {\sffamily\bfseries\color{wl-primary}}{.}{0.65em}{}
\theoremstyle{wlnote}
\newtheorem{definition}{Definition}[section]
\newtheorem{theorem}[definition]{Theorem}
\newtheorem{example}[definition]{Example}
\newtheorem{exercise}[definition]{Exercise}

\newtheoremstyle{wlnotekey}{8pt}{8pt}{\normalfont}{}%
  {\sffamily\bfseries}{}{0.65em}%
  {\textcolor{wl-accent}{\rule[0.2ex]{3pt}{1ex}}\enspace
    \thmname{#1}\thmnote{ (#3)}}
\theoremstyle{wlnotekey}
\newtheorem*{wlnotebox}{Key idea}
\theoremstyle{plain}

\endinput
