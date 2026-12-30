---
layout: homepage
title: About Me
nav_order: 1
nav_title: Home
---

<section class="home-hero" aria-labelledby="home-hero-title">
  <p class="hero-eyebrow"><span class="hero-pulse" aria-hidden="true"></span> HKUST (GZ) · AI Thrust</p>
  <h2 id="home-hero-title">Learning beyond Euclidean space.</h2>
  <p class="hero-summary">I explore geometric representations and optimization to make machine learning work across richer structures.</p>
  <div class="hero-art" aria-hidden="true"></div>
</section>

## About Me

I'm a Ph.D. student in the Artificial Intelligence Thrust at [The Hong Kong University of Science and Technology (Guangzhou)](https://www.hkust-gz.edu.cn/), supervised by Prof. [Menglin Yang](https://yangmenglinsite.github.io/) and co-supervised by Prof. [Yao Shu](https://yao.notion.site/). I received my M.S. from the [School of Data Science](https://saids.ustc.edu.cn/) at the [University of Science and Technology of China (USTC)](http://www.ustc.edu.cn/), where I was advised by Prof. [Wei Gong](https://ubiot.ustc.edu.cn/weigong/main.htm).

**I welcome opportunities for collaboration—please feel free to reach out.**

## Research Interests

- **Non-Euclidean Machine Learning**
- **Multi-Task Learning**

## News

{% assign recent = site.data.news | slice: 0, site.news_limit %}
{% include news.html items=recent %}
{% if site.data.news.size > site.news_limit %}
{% assign older = site.data.news | slice: site.news_limit, site.data.news.size %}
<details class="news-archive">
  <summary><span class="show-news">Show all news</span><span class="hide-news">Show less</span></summary>
  {% include news.html items=older %}
</details>
{% endif %}

{% include publications-preview.html %}
