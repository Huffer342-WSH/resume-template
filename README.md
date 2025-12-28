# 应届生简历模板

## 效果图

![效果图](./.assets/README/effect.png)

## 使用方法

### 安装软件

- [TeX Live](https://www.tug.org/texlive/)，Windows安装器为[install-tl-windows.exe](https://mirror.ctan.org/systems/texlive/tlnet/install-tl-windows.exe)，安装时可选镜像，安装时间较长
- (可选) [VSCode](https://code.visualstudio.com/Download) + [插件LaTeX Workshop](https://marketplace.visualstudio.com/items?itemName=James-Yu.latex-workshop)

### 编译

**命令行**

进入 `main.tex`所在目录，使用以下指令编译

```sh
latexmk
```

PDF生成在`build/main.pdf`

**VSCode**

使用 `LaTeX Workshop`插件，打开主文件 `main.tex`，点击右上角的绿色三角形编译，一次编译后可自动编译。
![vscode](./.assets/README/vscode.png)
