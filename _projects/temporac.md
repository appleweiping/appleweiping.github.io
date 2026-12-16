---
layout: page
title: TempoRAC
description: Lightweight 3.88M multi-rate ST-MAE token pyramids with density equivariance for tempo-invariant video repetition counting.
importance: 4
category: Vision, Remote Sensing & Astrophysics
permalink: /projects/temporac/
---

**TempoRAC** (*Lightweight Multi-Rate Token Pyramids for Tempo-Invariant Video Repetition Counting*) is a 3.88M-trainable-parameter RGB video repetition-counting framework evaluated across five random seeds.

### Technical Overview

- **Multi-Rate Two-Depth Token Pyramid:** Extracts multi-scale spatiotemporal token hierarchies (`s ∈ {2, 4, 8}`) from intermediate and final blocks of a frozen ST-MAE ViT-B/16 encoder with an algebraic cached `2×` pyramid shift (`12.11` decoder GFLOPs, `10.3 ms` latency, `105.2 MB` peak VRAM at 900 frames — `39×` fewer decoder FLOPs than ESCounts).
- **Mass-Conserving Density Equivariance:** Combines heterogeneous weak-count supervision with `1×/2×` temporal density equivariance across RepCount-A (`0.127` MAE), UCFRep, Countix, zero-shot QUVA (`0.190` MAE / `0.538` OBO), and `0.5×–2.0×` Tempo-Warp (`−45.5%` MAE vs. ESCounts).

### Links

- **GitHub Repository:** [github.com/appleweiping/TempoRAC](https://github.com/appleweiping/TempoRAC)
