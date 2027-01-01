# WestlakeU-LaTeX

[![许可证](https://img.shields.io/badge/license-LPPL--1.3c-blue)](LICENSE)
[![版本](https://img.shields.io/badge/version-v1.0.4-blue)](CHANGELOG.md)

简体中文 | [English](README.md)

本仓库提供一套西湖大学 LaTeX 文档模板。模板易于上手，可按需定制，帮助你为各类常用学术文档保持统一、专业的排版风格。

## 预览

西湖大学 LaTeX 模板涵盖报告、演示文稿、海报、信函和学术笔记。

[点击预览 👆](https://kairoswong.github.io/WestlakeU-LaTeX/)

![WestlakeU-LaTeX 网站首页](assets/web/homepage.png)

## 环境要求

- LaTeX 发行版（TeX Live、MacTeX 或 MiKTeX）
- `latexmk`（通常随 TeX Live 一同安装）
- XeLaTeX、Biber 和模板所用的常见 LaTeX 宏包
- 推荐安装 Times New Roman、Arial、Courier New、Microsoft YaHei 字体，海报模板还推荐安装 Raleway 和 Lato
- LaTeX 编辑器（可选，建议安装）

## 构建

推荐使用 **`make`** 构建。Linux 和 macOS 用户可直接在终端中运行，Windows 用户可通过 Git Bash 或 WSL 运行。

```bash
cd WestlakeU-LaTeX
make          # 构建全部模板
make beamer   # 构建指定模板
make clean    # 清理构建文件
make help     # 列出所有构建目标
```

也可以直接运行 `scripts/` 目录下的构建脚本。Windows PowerShell 用户可运行 `.\scripts\build.ps1`，Bash 用户可运行 `./scripts/build.sh`。生成的 PDF 保存在 `output/` 目录中，构建过程中的临时文件保存在 `.build/` 目录中。

## 模板使用

每个模板的正文和项目设置分别保存在 `src/<模板>/` 目录下的 `content.tex` 和 `main.tex` 中。通常只需完成以下三步。

1. 在 `main.tex` 中修改标题、作者、所属机构等信息。
2. 将 `content.tex` 中的示例正文替换为自己的内容。
3. 将图片放入 `assets/` 或模板目录下的 `figures/` 文件夹，并更新 `\includegraphics` 中的路径。

## 致谢

特别感谢西湖大学的教职员工在模板开发过程中提供的宝贵反馈与支持。

## 参与贡献

如果你发现问题或有改进建议，欢迎提交 Issue 或 Pull Request。我们欢迎各种形式的贡献！

## 许可证

本项目采用 LPPL-1.3c 许可证。详情请参阅 [LICENSE](LICENSE) 文件。
