---
layout: page
permalink: /repositories/
title: repositories
description: Pinned open-source systems and upstream bug fixes merged into EDA, AI/IR, and scientific computing libraries.
nav: true
nav_order: 4
---

{% if site.data.repositories.github_users %}

## GitHub Profile

<div class="repositories d-flex flex-wrap flex-md-row flex-column justify-content-between align-items-center">
  {% for user in site.data.repositories.github_users %}
    {% include repository/repo_user.liquid username=user %}
  {% endfor %}
</div>

---

{% endif %}

{% if site.data.repositories.github_repos %}

## Pinned Repositories

<div class="repositories d-flex flex-wrap flex-md-row flex-column justify-content-between align-items-center">
  {% for repo in site.data.repositories.github_repos %}
    {% include repository/repo.liquid repository=repo %}
  {% endfor %}
</div>

---

{% endif %}

## Upstream Open-Source Contributions

Selected bug fixes and engineering patches merged into external open-source libraries:

{% for group in site.data.contributions.groups %}
<h3 class="h5 mt-4">{{ group.area }}</h3>
<ul>
  {% for project in group.projects %}
    <li>
      <a href="https://github.com/{{ project.repo }}" target="_blank" rel="noopener noreferrer"><strong>{{ project.name }}</strong></a>
      <span class="text-muted">({{ project.about }})</span>
      <ul>
        {% for pr in project.prs %}
          <li>
            <a href="https://github.com/{{ project.repo }}/pull/{{ pr.number }}" target="_blank" rel="noopener noreferrer">#{{ pr.number }}</a>:
            {{ pr.title }}
          </li>
        {% endfor %}
      </ul>
    </li>
  {% endfor %}
</ul>
{% endfor %}
