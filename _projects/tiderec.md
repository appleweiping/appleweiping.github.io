---
layout: page
title: TideRec
description: Prompt-gated prefix-trie drift factorization and retraining-free serving refresh for generative LLM recommendation under demand drift.
importance: 1
category: Generative Recommendation
permalink: /projects/tiderec/
---

**TideRec** (*Trie-Integrated Drift Estimation for Recommendation*) breaks stale generative confidence under temporal demand drift in catalog-constrained generative LLM recommendation without retraining neural parameters.

### Technical Overview

- **Forecast-Matched Drift Estimation:** Decouples persistent semantic user-item affinity learned by LoRA-adapted generative recommenders from fast-moving catalog exposure shifts using strictly causal month-start popularity log-ratios.
- **Prompt-Gated Prefix-Trie Drift Factorization & Serving Refresh:** Projects item-level demand drift onto exact conditional prefix-trie transitions modulated by a lightweight detached prompt gate, enabling sub-second CPU refresh at serving time across eight Amazon Reviews 2023 benchmarks.
