---
layout: page
title: PRISM
description: Symmetry-invariant subspace synthesis and martingale-certified optimization for PVT-robust analog transistor sizing.
importance: 2
category: Analog & AMS EDA
permalink: /projects/prism/
---

**PRISM** (*Physics-Reflected Invariant Subspace and Martingale-Certified Optimization*) is a closed-loop analog and mixed-signal transistor-sizing framework operating under tight SPICE simulation budgets.

### Technical Overview

- **Symmetry-Orbit Subspace Projection:** Extracts exact netlist automorphism projectors from raw MOSFET connectivity to enforce differential and current-mirror matching by construction, paired with BSIM4 `.op` telemetry reflection.
- **Cross-Corner Co-Kriging & Martingale Certification:** Combines active-bin BSIM4 deck compilation, multi-corner residual co-kriging with optimistic LCB escalation, and propensity-exact knapsack-martingale risk control across PVT corners.
