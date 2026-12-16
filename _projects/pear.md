---
layout: page
title: PEAR
description: Forecast-matched popularity refresh and calibrated candidate scoring for generative LLM recommendation under demand drift.
importance: 1
category: Generative Recommendation
permalink: /projects/pear/
---

**PEAR** (*Popularity Estimation and Adaptive Refresh*) addresses temporal demand drift and stale popularity priors in catalog-constrained generative LLM recommendation.

### Technical Overview

- **Forecast-Matched Popularity Refresh:** Separates persistent semantic user-item affinity learned by LoRA-adapted generative recommenders from fast-moving item exposure dynamics using low-cost shared temporal statistics.
- **Catalog-Constrained Likelihood Calibration:** Integrates refreshed popularity priors with prefix-constrained beam decoding and local candidate normalizers across multi-domain recommendation benchmarks.
