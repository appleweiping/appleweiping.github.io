---
layout: page
title: STRATA
description: Simulation-verified topology recovery, polarity identification, and Pareto trade-off labeling for unlabeled AMS corpora.
importance: 4
category: Analog & AMS EDA
permalink: /projects/strata/
---

**STRATA** (*Simulation-Verified Topology Recovery and Trade-Off Atlas*) converts noisy, unlabeled analog and mixed-signal netlist corpora into canonical circuit topologies and verified multi-objective performance envelopes.

### Technical Overview

- **Canonical Topology & Port Recovery:** Repairs MOSFET dialect/well errors and drain-source inversions via a passive Dirichlet potential solver, extracts 1-WL symmetry orbits to deduplicate circuits, and identifies differential port polarity and CMFB observability with linearized small-signal probes.
- **Cross-Node Pareto Trade-Off Cards:** Generates simulation-verified performance trade-off atlases across 10 AMS circuit families on SkyWater SKY130 (130 nm), PTM 45 nm, and PTM 28 nm CMOS nodes.

### Links

- **Paper (arXiv):** [arXiv:2611.39313](https://arxiv.org/abs/2611.39313)
