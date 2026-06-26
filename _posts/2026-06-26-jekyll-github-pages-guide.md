---
layout: default
title: "使用 Jekyll 和 GitHub Pages 搭建个人博客全指南"
date: 2026-06-26 12:00:00 +0800
categories: [web, tutorial]
---

## 前言

Jekyll 是一个静态网站生成器，可以让你用 Markdown 编写内容，自动生成静态 HTML 页面。配合 GitHub Pages，你可以免费托管个人博客，无需服务器。

## 环境搭建

### 安装 Ruby 和 Jekyll

```bash
# 安装 Jekyll 和 Bundler
gem install jekyll bundler

# 创建新站点
jekyll new my-blog
cd my-blog
bundle exec jekyll serve
```

### 使用 Docker 本地预览

如果不想在本机安装 Ruby，可以用 Docker：

```bash
docker run --rm -v "$PWD:/srv/jekyll" -p 4000:4000 jekyll/jekyll:4.2 jekyll serve
```

## 目录结构

```
├── _config.yml       # 站点配置
├── _layouts/         # 布局模板
├── _includes/        # 可复用组件
├── _posts/           # 博客文章
├── assets/           # CSS、图片等静态资源
├── index.html        # 首页
└── Gemfile           # Ruby 依赖
```

## 核心概念

### Front Matter

每篇 Markdown 文件顶部的 YAML 配置块：

```yaml
---
layout: default
title: 文章标题
date: 2026-06-26
---
```

### Liquid 模板语法

Jekyll 使用 Liquid 模板引擎：

{% raw %}
```liquid
{% for post in site.posts %}
  <a href="{{ post.url }}">{{ post.title }}</a>
{% endfor %}
```
{% endraw %}

## GitHub Pages 自动部署

创建 `.github/workflows/deploy.yml`：

```yaml
name: Deploy Jekyll site
on:
  push:
    branches: [main]
jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: ruby/setup-ruby@v1
        with:
          ruby-version: '3.3'
      - run: bundle install
      - run: bundle exec jekyll build
      - uses: peaceiris/actions-gh-pages@v4
        with:
          github_token: ${{ secrets.GITHUB_TOKEN }}
          publish_dir: ./_site
```

## 总结

Jekyll + GitHub Pages 是搭建个人博客的理想组合：
- 免费托管，无需维护服务器
- Markdown 编写，专注内容
- Git 版本控制，修改可追溯
- 自动化部署，推送即发布
