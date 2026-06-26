# 刘祖涛的个人主页

[![Deploy Jekyll site to GitHub Pages](https://github.com/liuzutao/liuzutao.github.io/actions/workflows/deploy.yml/badge.svg)](https://github.com/liuzutao/liuzutao.github.io/actions/workflows/deploy.yml)

> 基于 Jekyll 4.3 + GitHub Pages 搭建的个人主页，2023级智能科学与技术学生 · 创新实验课程作品。

## 分支说明

- `main` — Jekyll 源代码分支（Markdown、布局、样式）
- `gh-pages` — 编译后的静态页面（由 GitHub Actions 自动生成）

## 本地预览

### 方式一：Docker（推荐，无需安装 Ruby）

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\dev.ps1
```

然后访问 http://localhost:4000

### 方式二：直接使用 Ruby

```bash
bundle install
bundle exec jekyll serve
```

## 自动部署

推送到 `main` 分支后，GitHub Actions 自动执行：

1. 检出源码
2. 安装 Ruby 依赖
3. 运行 `jekyll build`
4. 发布到 `gh-pages` 分支

## 技术栈

- Jekyll 4.3
- Liquid 模板引擎
- GitHub Actions CI/CD
- Docker Compose 本地开发环境
