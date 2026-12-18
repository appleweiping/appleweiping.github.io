---
layout: page
title: FLIGHT
description: Differentiable whole-brain Drosophila connectome compiler (FlyWire v783 + FlyVis) for multi-domain and replay-free continual learning.
importance: 3
category: Vision, NeuroAI & Scientific ML
permalink: /projects/flight/
---

**FLIGHT** (*Fly-Connectome Inhibition-Gated Heterogeneous Timescale Networks*) deterministically compiles the adult *Drosophila* whole-brain connectome (**FlyWire v783**: 139,248 proofread neurons and 54.49M synapses into 384 mesoscale populations covering 23,343 central and projection neurons) jointly with the 65-cell-type **FlyVis** retinotopic optic-lobe stem into a 436K-parameter multi-domain and continual learning substrate.

### Technical Overview

- **Dale-Signed Conductance Compiler (`DSCC`) & Multi-Timescale Dynamics (`HMTD`):** Compiles synaptic weights with proximal/distal row-$L_2$ normalization, empirical acetylcholine/GABA neurotransmitter polarities, and glutamatergic divisive shunting to break $2^N$ sign-gauge symmetry, coupling parallel `VPN → LH` innate spatial routing with four neuropil leak bands and GABAergic APL 12% $k$-winner-take-all Mushroom Body Kenyon Cells.
- **Dopaminergic Eligibility Plasticity (`DTEP`) & Virtual Neurogenetics:** Modulates `KC → MBON` compartments via PAM/PPL1 surprise gating and zero-replay zonal homeostatic cosine consolidation—reversing 21-graph Maslov–Sneppen topological null collapse by `+46.54 pp`, ranking `#1/9` on PathMNIST (`82.36%` Acc / `97.41%` AUROC) and PneumoniaMNIST AUROC (`95.75%`), achieving `#1/11` lowest replay-free Split-CIFAR-10 forgetting (`40.79%`), and reproducing innate-vision vs. Mushroom-Body double dissociation under zero-retraining virtual lesions.

### Links

- **GitHub Repository:** [github.com/appleweiping/FLIGHT](https://github.com/appleweiping/FLIGHT)
