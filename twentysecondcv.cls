%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Curriculum Vitae Class
% Modernized & ATS-safe derivative of Twenty Seconds CV
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\RequirePackage{fix-cm}
\ProvidesClass{twentysecondcv}[2026/12/26 Modern ATS-safe CV class]
\LoadClass[10pt]{article}
\NeedsTeXFormat{LaTeX2e}

%----------------------------------------------------------------------------------------
%	 REQUIRED PACKAGES
%----------------------------------------------------------------------------------------

\RequirePackage[sfdefault]{ClearSans}
\RequirePackage[utf8]{inputenc}
\RequirePackage[T1]{fontenc}
\RequirePackage{microtype}
\RequirePackage{tikz}
\RequirePackage{xcolor}
\RequirePackage{array}
\RequirePackage{ifthen}
\RequirePackage{parskip}
\RequirePackage{fontawesome}
\RequirePackage{enumitem}
\RequirePackage{accsupp}

\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax

%----------------------------------------------------------------------------------------
%	 COLOURS
%----------------------------------------------------------------------------------------

\definecolor{cvbanner}{HTML}{13294B}    % deep slate-navy header banner
\definecolor{cvbadge}{HTML}{23416E}     % subtle icon badge fill inside header
\definecolor{cvnavy}{HTML}{13294B}      % dark navy for section headings
\definecolor{cvlink}{HTML}{1E4E8C}      % refined blue for body links
\definecolor{cvtitleblue}{HTML}{B9D6FB} % crisp light-blue for header job title
\definecolor{cvsubtext}{HTML}{DFE9F7}   % soft off-white for header subtitle/details
\definecolor{cvtext}{HTML}{1E242B}      % primary body text
\definecolor{cvheading}{HTML}{111827}   % dark charcoal for entry titles
\definecolor{cvmuted}{HTML}{525E6B}     % muted slate for dates, locations, notes
\definecolor{cvrule}{HTML}{C7D5E5}      % subtle section divider rule

%----------------------------------------------------------------------------------------
%	 PAGE GEOMETRY, TYPOGRAPHY & FOOTER
%----------------------------------------------------------------------------------------

\RequirePackage[left=1.45cm,top=1.10cm,right=1.45cm,bottom=1.20cm,footskip=0.55cm,nohead]{geometry}

\setlength{\parindent}{0pt}
\setlength{\parskip}{2pt}
\hyphenpenalty=10000
\exhyphenpenalty=10000
\sloppy
\color{cvtext}

% Track total page count without extra packages
\AtEndDocument{\label{CVLastPage}}

% Subtle footer with candidate name and page X of Y
\def\@oddfoot{\footnotesize\color{cvmuted}\@cvname\ --- Curriculum Vitae\hfill Page \thepage\ of \pageref*{CVLastPage}}
\def\@evenfoot{\@oddfoot}

%----------------------------------------------------------------------------------------
%	 PERSONAL INFORMATION COMMANDS
%----------------------------------------------------------------------------------------

\def\@cvdate{}
\def\@cvmail{}
\def\@cvmailalt{}
\def\@cvgithub{}
\def\@cvlinkedin{}
\def\@cvscholar{}
\def\@cvorcid{}
\def\@cvnumberphone{}
\def\@cvaddress{}
\def\@profilepic{}
\def\@cvname{}
\def\@cvjobtitle{}
\def\@cvsubtitle{}

\newcommand{\cvdate}[1]{\renewcommand{\@cvdate}{#1}}
\newcommand{\cvmail}[1]{\renewcommand{\@cvmail}{#1}}
\newcommand{\cvmailalt}[1]{\renewcommand{\@cvmailalt}{#1}}
\newcommand{\cvgithub}[1]{\renewcommand{\@cvgithub}{#1}}
\newcommand{\cvlinkedin}[1]{\renewcommand{\@cvlinkedin}{#1}}
\newcommand{\cvscholar}[1]{\renewcommand{\@cvscholar}{#1}}
\newcommand{\cvorcid}[1]{\renewcommand{\@cvorcid}{#1}}
\newcommand{\cvnumberphone}[1]{\renewcommand{\@cvnumberphone}{#1}}
\newcommand{\cvaddress}[1]{\renewcommand{\@cvaddress}{#1}}
\newcommand{\profilepic}[1]{\renewcommand{\@profilepic}{#1}}
\newcommand{\cvname}[1]{\renewcommand{\@cvname}{#1}}
\newcommand{\cvjobtitle}[1]{\renewcommand{\@cvjobtitle}{#1}}
\newcommand{\cvsubtitle}[1]{\renewcommand{\@cvsubtitle}{#1}}

% ATS-safe icon badge (excluded from copied/extracted PDF text via ActualText={})
% \smash prevents the circular badge from inflating tabular row height & link hitboxes
\newcommand*\icon[1]{%
	\BeginAccSupp{method=escape,ActualText={}}%
	\smash{\tikz[baseline=(char.base)]{%
		\node[shape=circle, inner sep=0pt, minimum size=11.5pt, fill=cvbadge, text=white] (char) {\fontsize{7pt}{7pt}\selectfont #1};%
	}}%
	\EndAccSupp{}%
}

% Helper macro for the contact table inside the header
\newcommand{\@contacttable}{%
	\fontsize{8.1pt}{10pt}\selectfont
	\renewcommand{\arraystretch}{1.0}%
	\begin{tabular}{@{}c@{\hspace{0.20cm}}l@{}}
		\ifthenelse{\equal{\@cvdate}{}}{}{\icon{\faInfoCircle} & \color{cvsubtext}\@cvdate\\\noalign{\vskip 3.6pt}}%
		\ifthenelse{\equal{\@cvaddress}{}}{}{\icon{\faMapMarker} & \color{cvsubtext}\@cvaddress\\\noalign{\vskip 3.6pt}}%
		\ifthenelse{\equal{\@cvnumberphone}{}}{}{\icon{\faPhone} & \color{cvsubtext}\@cvnumberphone\\\noalign{\vskip 3.6pt}}%
		\ifthenelse{\equal{\@cvmail}{}}{}{\icon{\faEnvelope} & \href{mailto:\@cvmail}{\color{cvsubtext}\@cvmail}\ifthenelse{\equal{\@cvmailalt}{}}{}{\color{cvsubtext}\hspace{0.25em}|\hspace{0.25em}\href{mailto:\@cvmailalt}{\color{cvsubtext}\@cvmailalt}}\\\noalign{\vskip 3.6pt}}%
		\ifthenelse{\equal{\@cvgithub}{}}{}{\icon{\faGithub} & \href{https://github.com/\@cvgithub}{\color{cvsubtext}github.com/\@cvgithub}\\\noalign{\vskip 3.6pt}}%
		\ifthenelse{\equal{\@cvlinkedin}{}}{}{\icon{\faLinkedin} & \href{https://www.linkedin.com/in/\@cvlinkedin}{\color{cvsubtext}linkedin.com/in/\@cvlinkedin}\\\noalign{\vskip 3.6pt}}%
		\ifthenelse{\equal{\@cvscholar}{}}{}{\icon{\faGraduationCap} & \href{\@cvscholar}{\color{cvsubtext}Google Scholar}\ifthenelse{\equal{\@cvorcid}{}}{}{\color{cvsubtext}\hspace{0.25em}|\hspace{0.25em}\href{https://orcid.org/\@cvorcid}{\color{cvsubtext}ORCID: \@cvorcid}}\\}%
	\end{tabular}%
}

%----------------------------------------------------------------------------------------
%	 HEADER BANNER LAYOUT (NORMAL FLOW FOR CORRECT ATS READING ORDER)
%----------------------------------------------------------------------------------------

\newlength\imagewidth
\newlength\imagescale
\pgfmathsetlength{\imagewidth}{3.5cm}
\pgfmathsetlength{\imagescale}{\imagewidth/600}

\newcommand{\makeprofile}{%
	\ifthenelse{\equal{\@profilepic}{}}{%
		% Clean full-width executive banner (no photo — recommended for US/UK/AI labs)
		\vspace*{-\dimexpr 1.10cm + \topskip\relax}%
		\vbox to 3.70cm{%
			\vfill
			\noindent
			\begin{tikzpicture}[remember picture,overlay]
				\node[rectangle, fill=cvbanner, anchor=north, minimum width=\paperwidth, minimum height=3.70cm] at (current page.north) {};
			\end{tikzpicture}%
			\begin{minipage}[c]{10.65cm}
				\raggedright
				{\fontsize{23pt}{24.5pt}\selectfont\bfseries\color{white}\@cvname}\\[0.38em]
				{\fontsize{10.5pt}{13pt}\selectfont\bfseries\color{cvtitleblue}\@cvjobtitle}%
				\ifthenelse{\equal{\@cvsubtitle}{}}{}{\\[0.38em]{\fontsize{8.2pt}{11pt}\selectfont\color{cvsubtext}\@cvsubtitle}}
			\end{minipage}%
			\hfill
			\begin{minipage}[c]{7.15cm}
				\raggedleft
				\@contacttable
			\end{minipage}%
			\vfill
		}%
		\par\vspace{0.25cm}%
	}{%
		% Optional 3-column banner with circular photo (for EU/academic applications)
		\vspace*{-\dimexpr 1.10cm + \topskip\relax}%
		\vbox to 4.45cm{%
			\vfill
			\noindent
			\begin{tikzpicture}[remember picture,overlay]
				\node[rectangle, fill=cvbanner, anchor=north, minimum width=\paperwidth, minimum height=4.45cm] at (current page.north) {};
			\end{tikzpicture}%
			\begin{minipage}[c]{3.7cm}
				\begin{tikzpicture}[x=\imagescale,y=-\imagescale]
					\clip (600/2, 640/2) circle (600/2);
					\node[anchor=north west, inner sep=0pt, outer sep=0pt] at (0,0) {\includegraphics[width=\imagewidth]{\@profilepic}};
				\end{tikzpicture}%
			\end{minipage}%
			\hspace{0.30cm}%
			\begin{minipage}[c]{6.65cm}
				\raggedright
				{\fontsize{21pt}{23pt}\selectfont\bfseries\color{white}\@cvname}\\[0.38em]
				{\fontsize{10pt}{12.5pt}\selectfont\bfseries\color{cvtitleblue}\@cvjobtitle}%
				\ifthenelse{\equal{\@cvsubtitle}{}}{}{\\[0.35em]{\fontsize{8.2pt}{11pt}\selectfont\color{cvsubtext}\@cvsubtitle}}
			\end{minipage}%
			\hfill
			\begin{minipage}[c]{7.15cm}
				\raggedleft
				\@contacttable
			\end{minipage}%
			\vfill
		}%
		\par\vspace{0.22cm}%
	}%
}

%----------------------------------------------------------------------------------------
%	 SECTION HEADINGS
%----------------------------------------------------------------------------------------

\renewcommand{\section}[1]{%
	\par\vspace{0.34em}%
	{\fontsize{10.6pt}{12pt}\selectfont\bfseries\color{cvnavy}\MakeUppercase{#1}}\\[-0.40em]%
	{\color{cvrule}\rule{\linewidth}{0.75pt}}\par\vspace{0.14em}%
}

\renewcommand{\subsection}[1]{%
	\par\vspace{0.24em}%
	{\fontsize{9.2pt}{11pt}\selectfont\bfseries\color{cvmuted}\MakeUppercase{#1}}%
	\par\vspace{0.16em}%
}

%----------------------------------------------------------------------------------------
%	 TIMELINE LIST ENVIRONMENT (EXPERIENCE & EDUCATION)
%----------------------------------------------------------------------------------------

\setlength{\tabcolsep}{0pt}

\newenvironment{twenty}{%
	\begin{tabular}{@{}p{2.30cm}@{\hspace{0.35cm}}p{15.45cm}@{}}
}{%
	\end{tabular}%
}

\newcommand{\twentyitem}[4]{%
	\parbox[t]{2.30cm}{\raggedright\small\color{cvmuted}#1}%
	&%
	\parbox[t]{15.45cm}{%
		\raggedright
		{\bfseries\color{cvheading}#2}%
		\hfill%
		{\footnotesize\color{cvmuted}#3}\\[0.12em]%
		#4\vspace{0.28em}%
	}\\
}

%----------------------------------------------------------------------------------------
%	 PUBLICATIONS & PREPRINTS LIST ENVIRONMENT
%----------------------------------------------------------------------------------------

\newenvironment{twentyshort}{%
	\begin{tabular}{@{}>{\raggedright\small\leavevmode\color{cvmuted}}p{1.15cm}@{\hspace{0.30cm}}>{\raggedright}p{16.65cm}@{}}
}{%
	\end{tabular}%
}

\newcommand{\twentyitemshort}[2]{%
	#1 & #2\vspace{0.44em}\tabularnewline
}

%----------------------------------------------------------------------------------------
%	 HYPERREF
%----------------------------------------------------------------------------------------

\RequirePackage[%
  pdftex,%
  colorlinks=true,%
  bookmarksopen=true,%
  breaklinks=true,%
  linkcolor=cvlink,%
  anchorcolor=cvlink,%
  citecolor=cvlink,%
  urlcolor=cvlink,%
  bookmarksnumbered=false%
]{hyperref}
