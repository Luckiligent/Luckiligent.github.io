<ol class="bibliography">
{% for paper in include.papers %}
  {% assign paper_url = paper.paper %}
  {% unless paper_url contains '://' %}{% assign paper_url = paper_url | relative_url %}{% endunless %}
  <li class="pub-row">
    <div class="pub-figure">
      <span class="badge">{{ paper.conference_short }}</span>
      <img src="{{ paper.image | relative_url }}" class="teaser" alt="" loading="lazy" decoding="async">
    </div>
    <div class="pub-info">
      <div class="title"><a href="{{ paper_url | escape }}">{{ paper.title | escape }}</a></div>
      <div class="author">{{ paper.authors | replace: '†', '<sup>†</sup>' | replace: '#', '<sup>#</sup>' }}</div>
      <div class="periodical"><em>{{ paper.conference }}</em></div>
      {% if paper.summary %}<div class="summary">{{ paper.summary | escape }}</div>{% endif %}
      <div class="links">
        <a href="{{ paper_url | escape }}" target="_blank" rel="noopener">Paper</a>
        {% if paper.code %}<a href="{{ paper.code }}" target="_blank" rel="noopener">Code</a>{% endif %}
        {% if paper.bibtex %}<a href="{{ paper.bibtex | relative_url }}">BibTeX</a>{% endif %}
        {% if paper.project %}<a href="{{ paper.project }}" target="_blank" rel="noopener">Project</a>{% endif %}
        {% if paper.slides %}<a href="{{ paper.slides | relative_url }}" target="_blank" rel="noopener">Slides</a>{% endif %}
      </div>
    </div>
  </li>
{% endfor %}
</ol>
