---
layout: default
title: 学习博客
permalink: /blog/
---

<section class="section">
  <div class="container">
    <h2 class="section-title">学习博客</h2>
    {% if site.posts.size > 0 %}
    <div class="post-list">
      {% for post in site.posts %}
      <article class="post-item">
        <span class="post-date">{{ post.date | date: "%Y-%m-%d" }}</span>
        <a href="{{ post.url | relative_url }}" class="post-title">{{ post.title }}</a>
        <p class="post-excerpt">{{ post.excerpt | strip_html | truncate: 150 }}</p>
      </article>
      {% endfor %}
    </div>
    {% else %}
    <p class="text-muted">博客文章正在撰写中，敬请期待...</p>
    {% endif %}
  </div>
</section>
