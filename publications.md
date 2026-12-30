---
layout: homepage
title: Publications
permalink: /publications/
---
{% assign papers = site.data.publications.main | sort: "month" | reverse %}
{% assign first_author_papers = papers | where_exp: "paper", "paper.first_author == true" %}
{% assign other_papers = papers | where_exp: "paper", "paper.first_author != true" %}

<div class="publications">
<h2 id="first-author">First and Co-First Author Papers</h2>
{% include publications.md papers=first_author_papers %}

<h2 id="other-publications">Other Publications</h2>
{% include publications.md papers=other_papers %}
</div>
