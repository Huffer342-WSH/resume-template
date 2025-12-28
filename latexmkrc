# --- 输出目录设置 ---
# 对应参数: -outdir=%OUTDIR%
$out_dir = 'build';

# 对应参数: -auxdir=%OUTDIR%/aux
$aux_dir = 'build/aux';

# 对应参数: -emulate-aux-dir
# TexLive 的 xelatex 原生不支持 -aux-directory 参数，
# 开启此选项让 latexmk 模拟该功能（自动移动中间文件）
$emulate_aux = 1;

# --- 编译引擎设置 ---
# 设置生成 PDF (1 = pdf, 0 = dvi, etc.)
$pdf_mode = 1;

# 对应参数: -xelatex -synctex=1 -interaction=nonstopmode
# 定义 pdflatex 的具体执行命令为 xelatex
# %O 代表选项，%S 代表源文件
$pdflatex = 'xelatex -synctex=1 -interaction=nonstopmode %O %S';

# --- 参考文献设置 ---
# 对应参数: -bibtex
# 2 = 仅在通过 bib 文件检测到变化时运行 bibtex
$bibtex_use = 2;

# --- 清理设置 (可选) ---
# 定义运行 latexmk -c 时要清理的文件扩展名
$clean_ext = 'synctex.gz xdv';
