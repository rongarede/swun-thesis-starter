% ============================================================
% swunthesis.cls - 西南民族大学研究生学位论文 LaTeX 模板
% ============================================================
% 版本: 1.0.0
% 日期: 2026-02-08
% 格式依据: 《西南民族大学研究生学位论文写作规范》(2022版)
% ============================================================

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{swunthesis}[2026/02/08 v1.0.0 SWUN Thesis Template]

% 类文件范围内使 @ 成为字母
\makeatletter

% ============================================================
% 选项定义
% ============================================================
\RequirePackage{kvoptions}
\SetupKeyvalOptions{
  family=swun,
  prefix=swun@
}

% 学位类型
\DeclareBoolOption[false]{master}
\DeclareBoolOption[false]{doctor}
\DeclareBoolOption[false]{professional}

% 章节编号版式
\DeclareBoolOption[true]{stylearabic}    % 第1章/1.1/1.1.1
\DeclareBoolOption[false]{stylechinese}   % 第一章/第一节/一

% 参考文献格式
\DeclareBoolOption[true]{numeric}   % 顺序编码制
\DeclareBoolOption[false]{authoryear} % 著者-出版年制

% 双面打印
\DeclareBoolOption[true]{twoside}
\DeclareBoolOption[false]{oneside}

\DeclareDefaultOption{\PassOptionsToClass{\CurrentOption}{ctexbook}}
\ProcessKeyvalOptions{swun}

% ============================================================
% 基础文档类
% ============================================================
\ifswun@twoside
  \PassOptionsToClass{twoside}{ctexbook}
\else
  \PassOptionsToClass{oneside}{ctexbook}
\fi

\LoadClass[UTF8,a4paper,zihao=-4,fontset=none]{ctexbook}

% ============================================================
% 必需宏包
% ============================================================
\RequirePackage{geometry}      % 页面设置
\RequirePackage{setspace}      % 行距设置
\RequirePackage[indentafter]{titlesec} % 章节标题格式，indentafter 确保标题后首段缩进
\RequirePackage{fancyhdr}      % 页眉页脚
\RequirePackage{tocloft}       % 目录格式
\RequirePackage{caption}       % 图表标题
\RequirePackage{subcaption}    % 子图支持
\RequirePackage{graphicx}      % 图片支持
\RequirePackage{float}         % 浮动体控制
\RequirePackage[section]{placeins} % 浮动体不跨节
\RequirePackage{enumitem}      % 列表环境
\RequirePackage{xeCJK}         % 中文支持
\RequirePackage{amsmath}       % 数学公式
\RequirePackage{booktabs}      % 三线表
\RequirePackage{longtable}     % 长表格
\RequirePackage{multirow}      % 多行合并
\RequirePackage{array}         % 表格增强
\RequirePackage{hyperref}      % 超链接
\RequirePackage{xcolor}        % 颜色
\RequirePackage{etoolbox}      % 工具宏包
\RequirePackage{indentfirst}   % 首行缩进
\RequirePackage{ulem}          % 下划线支持

% ============================================================
% 参考文献支持 (biblatex)
% ============================================================
\ifswun@authoryear
  \RequirePackage[backend=biber,
                  style=gb7714-2015ay,
                  doi=false,
                  gbnamefmt=lowercase,
                  gbpub=false,
                  gbalign=left]{biblatex}
\else
  \RequirePackage[backend=biber,
                  style=gb7714-2015,
                  doi=false,
                  gbtitlelink=false,
                  url=false,
                  gbnamefmt=lowercase,
                  gbpub=false,
                  gbalign=left]{biblatex}
\fi

% ============================================================
% 页面设置
% ============================================================
% A4 纸张，上下 3.0cm，左右 2.7cm
\geometry{
  paper=a4paper,
  top=3.0cm,
  bottom=3.0cm,
  left=2.7cm,
  right=2.7cm,
  headheight=15pt,
  headsep=20pt,
  footskip=25pt
}

% ============================================================
% 字体设置
% ============================================================
% 中文字体配置 (macOS 系统字体)
\setCJKmainfont{Songti SC}[          % 宋体
  AutoFakeBold=2.5,
  AutoFakeSlant=0.2
]
\setCJKsansfont{Heiti SC}[          % 黑体
  AutoFakeBold=2.5
]
\IfFontExistsTF{STFangsong}{
  \setCJKmonofont{STFangsong}        % 仿宋（优先）
}{
  % 当前环境缺少 STFangsong 时使用宋体回退，避免编译中断
  \setCJKmonofont{Songti SC}
}

% 英文字体
\setmainfont{Times New Roman}
\setsansfont{Arial}
\setmonofont{Courier New}

% ============================================================
% 字号定义 (单位: pt)
% ============================================================
% 三号 = 16pt，小三号 = 15pt，四号 = 14pt，小四号 = 12pt，小五号 = 9pt
\newcommand{\sanhao}{\fontsize{16pt}{24pt}\selectfont}
\newcommand{\xiaosan}{\fontsize{15pt}{22pt}\selectfont}
\newcommand{\sihao}{\fontsize{14pt}{21pt}\selectfont}
\newcommand{\xiaosi}{\fontsize{12pt}{18pt}\selectfont}
\newcommand{\xiaowu}{\fontsize{9pt}{13.5pt}\selectfont}

% ============================================================
% 段落设置
% ============================================================
% 1.5倍行距
\onehalfspacing

% 首行缩进 2 字符
\setlength{\parindent}{2em}

% 段落间距
\setlength{\parskip}{0pt plus 2pt minus 1pt}

% ============================================================
% 章节标题格式
% ============================================================
\ifswun@stylearabic
  % ============ 版式1: 第1章 / 1.1 / 1.1.1 ============
  
  % 章标题: 小三号黑体居中，段前段后各 24pt
  \ctexset{
    chapter = {
      name = {第,章},
      number = \arabic{chapter},
      format = \centering\xiaosan\bfseries\sffamily,
      beforeskip = 24pt,
      afterskip = 24pt,
      pagestyle = fancy
    }
  }
  
  % 节标题: 四号黑体，段前段后各 12pt
  \ctexset{
    section = {
      format = \sihao\bfseries\sffamily,
      beforeskip = 12pt,
      afterskip = 12pt,
      numbering = true
    }
  }
  
  % 小节标题: 小四号黑体，段前段后各 6pt
  \ctexset{
    subsection = {
      format = \xiaosi\bfseries\sffamily,
      beforeskip = 6pt,
      afterskip = 6pt,
      numbering = true
    }
  }
  
  % 三级标题: 小四号宋体加粗
  \ctexset{
    subsubsection = {
      format = \xiaosi\bfseries,
      beforeskip = 6pt,
      afterskip = 6pt
    }
  }
  
\else
  % ============ 版式2: 第一章 / 第一节 / 一 ============
  
  % 章标题: 小三号黑体居中
  \ctexset{
    chapter = {
      name = {第,章},
      number = \chinese{chapter},
      format = \centering\xiaosan\bfseries\sffamily,
      beforeskip = 24pt,
      afterskip = 24pt,
      pagestyle = fancy
    }
  }
  
  % 节标题: 四号黑体
  \ctexset{
    section = {
      name = {第,节},
      number = \chinese{section},
      format = \sihao\bfseries\sffamily,
      beforeskip = 12pt,
      afterskip = 12pt
    }
  }
  
  % 小节标题: 小四号黑体
  \ctexset{
    subsection = {
      number = \chinese{subsection}、,
      format = \xiaosi\bfseries\sffamily,
      beforeskip = 6pt,
      afterskip = 6pt
    }
  }
\fi

% 四级标题（\paragraph）统一约束：
% 1) 编号样式为 (1)(2)(3)...
% 2) 每个 \subsection 内重置编号
% 3) 使用 block 样式，标题单独成行（非 run-in）
\setcounter{secnumdepth}{4}
\@addtoreset{paragraph}{subsection}
\renewcommand{\theparagraph}{(\arabic{paragraph})}
\titleformat{\paragraph}[block]
  {\xiaosi\bfseries}
  {\theparagraph}
  {0.5em}
  {}
% 标题行与正文统一首行缩进口径：\paragraph 标题左缩进一个段首宽度
\titlespacing{\paragraph}{\parindent}{6pt}{6pt}

% ============================================================
% 页眉页脚设置
% ============================================================
\pagestyle{fancy}
\fancyhf{}

% 页眉: 奇偶页不同
\if@twoside
  \fancyhead[CO]{\small 西南民族大学学位论文}
  \fancyhead[CE]{\small \leftmark}
\else
  \fancyhead[C]{\small 西南民族大学学位论文}
\fi

% 页脚: 页码居中
\fancyfoot[C]{\thepage}

% 去掉页眉横线
\renewcommand{\headrulewidth}{0.4pt}
\renewcommand{\footrulewidth}{0pt}

% 目录页样式
\fancypagestyle{plain}{
  \fancyhf{}
  \fancyfoot[C]{\thepage}
  \renewcommand{\headrulewidth}{0pt}
}

% ============================================================
% 目录格式
% ============================================================
% 目录标题: 三号黑体居中
\renewcommand{\cftchapfont}{\xiaosi\bfseries\sffamily}
\renewcommand{\cftsecfont}{\xiaosi\sffamily}
\renewcommand{\cftsubsecfont}{\xiaosi}

% 目录项间距
\setlength{\cftbeforechapskip}{6pt}
\setlength{\cftbeforesecskip}{3pt}
\setlength{\cftbeforesubsecskip}{3pt}

% 目录缩进
\setlength{\cftchapindent}{0em}
\setlength{\cftsecindent}{2em}
\setlength{\cftsubsecindent}{4em}

% 页码格式
\renewcommand{\cftchapleader}{\cftdotfill{\cftdotsep}}
\renewcommand{\cftsecleader}{\cftdotfill{\cftdotsep}}

% 目录标题格式
\renewcommand{\contentsname}{\centering\sanhao\bfseries\sffamily 目\quad 录}

% ============================================================
% 图表标题格式
% ============================================================
% 图表编号: 章-序号
\renewcommand{\thefigure}{\arabic{chapter}-\arabic{figure}}
\renewcommand{\thetable}{\arabic{chapter}-\arabic{table}}

% 图表标题: 小五号宋体
\DeclareCaptionFont{xiaowu}{\xiaowu}
\captionsetup{
  font=xiaowu,
  labelfont=bf,
  labelsep=space,
  skip=10pt
}

% 图标题在下方，表标题在上方
\captionsetup[figure]{position=below}
\captionsetup[table]{position=above}

% 双语图表标题命令
% 参数：#1=中文标题（进入目录，正常编号）
%       #2=英文标题（不进入目录，带 Figure/Table 前缀）
\newcommand{\bilingualcaption}[2]{%
  \caption{#1}%
  \vspace{-4pt}%
  \caption*{%
    \xiaowu
    \ifdefstring{\@captype}{figure}{Figure~\thefigure\space #2}{%
      \ifdefstring{\@captype}{table}{Table~\thetable\space #2}{#2}%
    }%
  }%
}

% ============================================================
% 脚注格式
% ============================================================
% 脚注: 小五号宋体，单倍行距
\renewcommand{\footnotesize}{\xiaowu}
\setlength{\footnotesep}{0pt}
\setlength{\skip\footins}{10pt plus 2pt minus 2pt}

% 脚注编号使用圈码①②③
\renewcommand{\thefootnote}{\textcircled{\arabic{footnote}}}

% 脚注间距（已禁用，需 footmisc 包支持）
% \setlength{\footnotemargin}{1.5em}

% ============================================================
% 列表环境
% ============================================================
% 列表项间距
\setlist{
  itemsep=0pt,
  parsep=0pt,
  topsep=6pt,
  partopsep=0pt,
  labelsep=0.5em
}
\setlist[itemize,1]{leftmargin=2em,labelwidth=1em,itemindent=0pt,listparindent=\parindent,align=left}
\setlist[itemize,2]{leftmargin=2.5em,labelwidth=1em,itemindent=0pt,listparindent=\parindent,align=left}
\setlist[enumerate,1]{leftmargin=2.5em,labelwidth=1.5em,itemindent=0pt,listparindent=\parindent,align=left}
\setlist[enumerate,2]{leftmargin=3em,labelwidth=2em,itemindent=0pt,listparindent=\parindent,align=left}
\setlist[description]{leftmargin=2em,itemindent=0pt,listparindent=\parindent,style=standard,font=\normalfont}

% ============================================================
% 浮动体设置
% ============================================================
% 浮动体位置优先级
\renewcommand{\textfraction}{0.15}
\renewcommand{\topfraction}{0.85}
\renewcommand{\bottomfraction}{0.65}
\renewcommand{\floatpagefraction}{0.60}

% 浮动体间距
\setlength{\floatsep}{12pt plus 2pt minus 2pt}
\setlength{\textfloatsep}{20pt plus 2pt minus 4pt}
\setlength{\intextsep}{12pt plus 2pt minus 2pt}

% ============================================================
% 数学公式
% ============================================================
% 公式编号: 章-序号
\renewcommand{\theequation}{\arabic{chapter}-\arabic{equation}}

% ============================================================
% 参考文献设置
% ============================================================
% 参考文献标题
\defbibheading{bibliography}[参考文献]{%
  \chapter*{#1}%
  \addcontentsline{toc}{chapter}{#1}%
  \markboth{#1}{#1}%
}

% 参考文献行距
\appto{\bibsetup}{\onehalfspacing}

% ============================================================
% 摘要环境
% ============================================================
% 中文摘要
\newenvironment{cnabstract}{%
  \chapter*{摘\quad 要}%
  \addcontentsline{toc}{chapter}{摘要}%
  \markboth{摘要}{摘要}%
}{}

% 中文关键词
\newcommand{\cnkeywords}[1]{%
  \vspace{12pt}%
  \noindent\textbf{关键词：}#1%
}

% 英文摘要
\newenvironment{enabstract}{%
  \chapter*{Abstract}%
  \addcontentsline{toc}{chapter}{Abstract}%
  \markboth{Abstract}{Abstract}%
}{}

% 英文关键词
\newcommand{\enkeywords}[1]{%
  \vspace{12pt}%
  \noindent\textbf{Key words: }#1%
}

% ============================================================
% 致谢环境
% ============================================================
\newenvironment{acknowledgements}{%
  \chapter*{致\quad 谢}%
  \addcontentsline{toc}{chapter}{致谢}%
  \markboth{致谢}{致谢}%
}{}

% ============================================================
% 封面信息命令
% ============================================================
% 学位类型
\ifswun@doctor
  \newcommand{\@degreetype}{博士学位论文}
\else
  \ifswun@professional
    \newcommand{\@degreetype}{专业学位硕士学位论文}
  \else
    \newcommand{\@degreetype}{硕士学位论文}
  \fi
\fi

% 封面信息变量
\renewcommand{\@title}{}
\renewcommand{\@author}{}
\newcommand{\@studentid}{}
\newcommand{\@discipline}{}
\newcommand{\@major}{}
\newcommand{\@research}{}
\newcommand{\@supervisor}{}
\newcommand{\@college}{}
\newcommand{\@completedate}{}
\newcommand{\@submitdate}{}

% 封面信息设置命令
\renewcommand{\title}[1]{\renewcommand{\@title}{#1}}
\renewcommand{\author}[1]{\renewcommand{\@author}{#1}}
\newcommand{\studentid}[1]{\renewcommand{\@studentid}{#1}}
\newcommand{\discipline}[1]{\renewcommand{\@discipline}{#1}}
\newcommand{\major}[1]{\renewcommand{\@major}{#1}}
\newcommand{\research}[1]{\renewcommand{\@research}{#1}}
\newcommand{\supervisor}[1]{\renewcommand{\@supervisor}{#1}}
\newcommand{\college}[1]{\renewcommand{\@college}{#1}}
\newcommand{\completedate}[1]{\renewcommand{\@completedate}{#1}}
\newcommand{\submitdate}[1]{\renewcommand{\@submitdate}{#1}}

% ============================================================
% 封面生成命令
% ============================================================
\newcommand{\makecover}{%
  \begin{titlepage}
    \begin{center}
      \vspace*{2cm}
      
      % 学校 Logo（可选）
      % \includegraphics[width=3cm]{logo.png}
      
      \vspace{1cm}
      
      % 学位类型
      {\fontsize{22pt}{33pt}\selectfont\bfseries\sffamily \@degreetype}
      
      \vspace{3cm}
      
      % 论文题目
      {\fontsize{18pt}{27pt}\selectfont\bfseries 题\quad 目}
      
      \vspace{0.5cm}
      
      {\fontsize{16pt}{24pt}\selectfont\underline{\makebox[10cm]{\@title}}}
      
      \vspace{3cm}
      
      % 作者信息表格
      \begin{tabular}{rl}
        {\sihao 作\quad 者：} & {\sihao \underline{\makebox[6cm]{\@author}}} \\[0.8cm]
        {\sihao 完成日期：} & {\sihao \underline{\makebox[6cm]{\@completedate}}} \\[0.8cm]
        {\sihao 学科门类：} & {\sihao \underline{\makebox[6cm]{\@discipline}}} \\[0.8cm]
        {\sihao 专\quad 业：} & {\sihao \underline{\makebox[6cm]{\@major}}} \\[0.8cm]
        {\sihao 研究方向：} & {\sihao \underline{\makebox[6cm]{\@research}}} \\[0.8cm]
        {\sihao 指导教师：} & {\sihao \underline{\makebox[6cm]{\@supervisor}}} \\[0.8cm]
        {\sihao 学\quad 院：} & {\sihao \underline{\makebox[6cm]{\@college}}} \\[0.8cm]
      \end{tabular}
      
      \vfill
      
      % 定稿日期
      {\sihao 论文定稿日期 \@submitdate}
      
    \end{center}
  \end{titlepage}
}

% ============================================================
% 原创性声明
% ============================================================
\newcommand{\makedeclaration}{%
  \chapter*{原创性声明}
  \addcontentsline{toc}{chapter}{原创性声明}
  
  本人郑重声明：本学位论文成果是本人在西南民族大学读书期间在导师指导下取得的，论文成果归西南民族大学所有。除了文中特别加以标注和致谢的地方外，论文中不包含其他人已经发表或撰写过的研究成果，也不包含为获得西南民族大学或其他教育机构的学位或证书而使用过的材料。与我一同工作的同志对本研究所做的任何贡献均已在论文中作了明确的说明并表示谢意。
  
  \vspace{2cm}
  
  \noindent 作者签名：\underline{\makebox[4cm]{}} \hspace{2cm}
  日期：\underline{\makebox[3cm]{}} 年 \underline{\makebox[1cm]{}} 月 \underline{\makebox[1cm]{}} 日
  
  \vspace{3cm}
  
  \noindent\textbf{\sihao 学位论文版权使用授权书}
  
  \vspace{0.5cm}
  
  本人同意学校根据《中华人民共和国学位条例暂行实施办法》等有关规定保留本人学位论文并向国家有关部门或资料库送交论文纸件或电子版本，允许论文被查阅和借阅；本人同意西南民族大学可以将论文的全部或者部分内容编入有关数据库进行检索，可以采用影印、缩印或者其它复制手段和汇编学位论文，同时授权中国学术期刊电子杂志社等单位将本论文收录到《中国优秀硕士学位论文全文数据库》、《中国博士学位论文全文数据库》等数据库，并通过网络向社会公众提供信息服务。
  
  \vspace{2cm}
  
  \noindent 导师签名：\underline{\makebox[4cm]{}} \hspace{2cm}
  日期：\underline{\makebox[3cm]{}} 年 \underline{\makebox[1cm]{}} 月 \underline{\makebox[1cm]{}} 日
  
  \vspace{1cm}
  
  \noindent 作者签名：\underline{\makebox[4cm]{}} \hspace{2cm}
  日期：\underline{\makebox[3cm]{}} 年 \underline{\makebox[1cm]{}} 月 \underline{\makebox[1cm]{}} 日
}

% ============================================================
% 超链接设置 (放在最后)
% ============================================================
\hypersetup{
  colorlinks=true,
  linkcolor=black,
  filecolor=black,
  urlcolor=black,
  citecolor=black,
  bookmarksnumbered=true,
  bookmarksopen=true,
  pdfstartview=FitH
}

% ============================================================
% 结束
% ============================================================
\makeatother
\endinput
