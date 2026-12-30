---
layout: homepage
title: Publications
nav_order: 2
description: Publications by Linxiao Cao on geometric learning, multi-task optimization, retrieval-augmented generation, and federated learning.
permalink: /publications/
---
{% assign papers = site.data.publications.main | sort: "month" | reverse %}
{% assign first_author_papers = papers | where_exp: "paper", "paper.first_author == true" %}
{% assign other_papers = papers | where_exp: "paper", "paper.first_author != true" %}

<div class="publications">
{% include authorship.html %}
<h2 id="first-author">First and Co-First Author Papers</h2>
{% include publications.md papers=first_author_papers %}

<h2 id="other-publications">Other Publications</h2>
{% include publications.md papers=other_papers %}
</div>
