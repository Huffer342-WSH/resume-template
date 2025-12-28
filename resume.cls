\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{resume}[2025/01/01 Resume Class]

\LoadClass[11pt, a4paper]{article}

% --- 基础包 ---
\RequirePackage[quiet]{xeCJK}
\RequirePackage{geometry}
\RequirePackage{fontawesome5}
\RequirePackage{titlesec}
\RequirePackage{enumitem}
\RequirePackage{hyperref}
\RequirePackage{graphicx}
\RequirePackage{tikz}
\RequirePackage{xcolor}
\RequirePackage{calc}
\RequirePackage{tcolorbox}
\tcbuselibrary{skins, breakable}

% --- 页面设置 ---
\geometry{left=1.5cm, right=1.5cm, top=1.5cm, bottom=1.5cm}
\pagestyle{empty}

% --- 字体设置 ---
\setmainfont{Arial}
\setCJKmainfont[AutoFakeBold=2.5, ItalicFont=KaiTi]{SimHei}
\setCJKsansfont[AutoFakeBold=2.5]{SimHei}

% --- 颜色定义 ---
\definecolor{themeColor}{RGB}{0, 0, 0}
\definecolor{companyColor}{RGB}{0, 0, 0}
\definecolor{lineColor}{RGB}{220, 220, 220}

% --- 主题加载 ---
\newcommand{\loadtheme}[1]{\usepackage{themes/#1}}



% --- 模块标题格式 ---
\titleformat{\section}
{\Large\bfseries\color{themeColor}}{}{0em}{}
[\titlerule]
\titlespacing*{\section}{0pt}{12pt}{8pt}

% --- 顶部个人信息 ---
% 参数: {姓名}{手机}{邮箱}{自定义信息}{照片路径}{校徽路径(可选)}
\newcommand{\header}[6]{
    \noindent
    \begin{tikzpicture}
        % 全局设置：节点内边距为0，锚点默认为北(上)
        \tikzset{every node/.style={inner sep=0pt, outer sep=0pt, anchor=north}}

        % --- 1. 左侧：校徽 (可选) ---
        % 逻辑：只有当参数 #6 不为空时，才绘制这个节点
        \ifx&#6&
        % 参数为空，什么都不做
        \else
        \node[anchor=north west] at (0,0) {
            % 高度限制为 3cm，宽度自适应
            \includegraphics[width=4.5cm, height=2cm, keepaspectratio]{#6}
        };
        \fi

        % --- 2. 右侧：照片 (固定在页面最右侧) ---
        \node[anchor=north east] at (\textwidth, 0) {
            \includegraphics[width=2.5cm, height=3.5cm, keepaspectratio]{#5}
        };

        % --- 3. 中间：文本信息 (页面水平居中，图层最上) ---
        \node at (0.5\textwidth, 0) {
            \begin{minipage}[t]{\textwidth}
                \centering
                {\Huge\bfseries #1} \\[0.5em]
                {\color{black!80}
                \faPhone\ #2 \quad \textbullet \quad \faEnvelope\ \href{mailto:#3}{#3} \\
                \vspace{0.3em}
                #4 % 自定义信息区域
                }
            \end{minipage}
        };
    \end{tikzpicture}
    \vspace{0.5em}
}

% --- 教育经历 ---

% 学校标签
\newcommand{\schooltag}[1]{%
    \ifx&#1&\else%
    \hspace{0.3em}%
    % yshift微调tag的高度，对齐‘学校名称’中位
    \tikz[baseline={([yshift=-0.7ex]X.center)}] {%
        \node[
            draw=themeColor,
            fill=themeColor!10,
            text=themeColor,
            rounded corners=2pt,
            inner sep=1.5pt, % 稍微减小内边距，使标签更精致，不显得臃肿
            font=\scriptsize\bfseries
        ] (X) {#1};
    }%
    \fi%
}

% 参数: {时间}{学校}{Tag}{学位}{专业}{实验室(可选)}{校园经历(可选)}
\newcommand{\eduEntry}[7]{
    % 第一行: 学校 | Tag | 时间
    % 注意：这里 \par 确保了第一行结束
    \noindent \textbf{#2} \schooltag{#3} \hfill #1 \par

    % 第二行: 学位 | 专业 (使用空格分离)
    \noindent #4 \quad #5 \par

    % 第三行: 实验室 (可选)
    \ifx&#6&% 如果 #6 为空则不显示
    \else
    \noindent #6 \par
    \fi

    % 第四行: 校园经历 (可选)
    \ifx&#7&% 如果 #7 为空则不显示
    \else
    \noindent #7 \par
    \fi

    \vspace{0.6em} % 段后间距
}

% --- 实习/项目经历 ---
\newenvironment{experience}[3]{
    \begin{tcolorbox}[
            blanker, breakable,
            left=12pt, top=0pt, bottom=0pt,
            before skip=10pt, after skip=10pt,
            borderline west={2pt}{0pt}{lineColor}
        ]
        \noindent
        {\Large\bfseries\color{companyColor} #1}
        \hspace{0.8em}
        {\bfseries\color{black!80} #3}
        \hfill
        {\color{black} #2}
        \par
        \vspace{0.3em}
        }{
    \end{tcolorbox}
}

% 子内容：项目职责、主要工作
\newcommand{\expContent}[2]{
    \noindent \textbf{#1}：#2 \par
    \vspace{0.3em}
}

% --- 列表环境 ---
\setlist[itemize]{leftmargin=1.5em, itemsep=0pt, topsep=0pt, parsep=0pt}

% --- 链接设置 ---
\AtBeginDocument{
    \hypersetup{colorlinks=true, linkcolor=themeColor, urlcolor=themeColor}
}
