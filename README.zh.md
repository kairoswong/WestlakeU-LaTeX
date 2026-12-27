# WestlakeU-LaTeX

[![License](https://img.shields.io/badge/license-LPPL--1.3c-blue)](LICENSE)
[![版本](https://img.shields.io/badge/version-v1.0.3-blue)](CHANGELOG.md)

简体中文 | [English](README.md)

本仓库提供用于制作西湖大学相关文档的 LaTeX 模板。模板支持自定义，可帮助你在各类常用学术文档中保持统一、专业的视觉效果。

## 模板预览


|      模板      | 预览 |
| :---------------: | :----: |
| **📊 Beamer** | <img src="assets/preview/beamer.jpg" width="50%" /> |
| **✉️ Letter** | <img src="assets/preview/letter.jpg" width="50%" /> |
| **🖼️ Poster** | <img src="assets/preview/poster.jpg" width="50%" /> |
| **📝 Report** | <img src="assets/preview/report.jpg" width="50%" /> |

## 项目结构

```text
WestlakeU-LaTeX/
├── src/              # 模板源文件
│   ├── beamer/       # Beamer 演示文稿模板
│   ├── letter/       # 信函模板
│   ├── poster/       # 海报模板
│   └── report/       # 报告模板
├── output/           # 生成的 PDF 文件
├── style/            # 共享样式文件（.sty）
├── scripts/          # 构建辅助脚本
├── assets/           # 徽标、图片和预览图
├── tests/            # 跨平台冒烟测试
├── .github/          # CI 工作流、TeX 依赖和社区模板
├── .latexmkrc        # 共享的 XeLaTeX 与 latexmk 默认配置
├── Makefile          # 主要构建入口（Linux/macOS）
└── CHANGELOG.md      # 版本更新记录
```

欢迎贡献更多模板！

## 环境要求

- LaTeX 发行版（TeX Live、MacTeX 或 MiKTeX）
- `latexmk`（通常随 TeX Live 一起安装）
- XeLaTeX、Biber 以及模板使用的常用 LaTeX 宏包
- 推荐字体：Times New Roman、Arial、Courier New、Microsoft YaHei；海报模板另需 Raleway 和 Lato
- LaTeX 编辑器（可选，但推荐安装）
- 基本的 LaTeX 语法知识

## 构建

主要构建方式是 **`make`**（可用于 Linux/macOS，也可在 Windows 的 Git Bash 或 WSL 中使用）。

```bash
cd WestlakeU-LaTeX
make          # 构建全部模板
make beamer   # 构建指定模板
make clean    # 清理构建产物
make help     # 显示全部构建目标
```

`scripts/` 中同样提供了原始构建脚本：在 Windows PowerShell 中使用 `.\scripts\build.ps1`，在 Bash 中使用 `./scripts/build.sh`。生成的 PDF 会保存在 `output/` 目录中，临时构建文件保存在 `.build/` 目录中。

运行冒烟测试可构建全部四个模板，并检查 PDF、页数和日志。测试需要 Poppler 提供的 `pdfinfo`。

```bash
bash tests/smoke.sh
```

```powershell
.\tests\smoke.ps1
```

## 模板使用

每个模板将可编辑内容放在 `src/<template>/content.tex` 中，将项目设置放在同一目录下的 `main.tex` 中。大多数情况下，你只需：

1. 在 `main.tex` 中修改标题、作者、机构及其他元数据。
2. 将 `content.tex` 中的示例正文替换为自己的内容。
3. 将图片放入 `assets/` 或本地 `figures/` 目录，并更新 `\includegraphics` 路径。

## 致谢

诚挚感谢西湖大学各位老师和同学在模板开发过程中提供的宝贵反馈与支持。

## 参与贡献

如果你发现问题或有改进建议，欢迎提交 issue 或 PR。始终欢迎各种形式的贡献！

## 许可证

本项目采用 LPPL-1.3c 许可证。更多信息请参阅 [LICENSE](LICENSE) 文件。
