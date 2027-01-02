---
layout: page
title: SPECTRA
description: Executable gm/Id symbolic synthesis and 45-corner SKY130 robust analog optimization with SPECTRA-Bench.
importance: 3
category: Analog & AMS EDA
permalink: /projects/spectra/
---

**SPECTRA** (*Symbolic Program Execution and Corner-Targeted Robust Analog Optimization*) compiles natural-language analog circuit specifications into 45-corner PVT-verified and Pelgrom-mismatch-checked SkyWater SKY130 130 nm BSIM4 netlists.

### Technical Overview

- **Executable `gm/Id` Design-Intent Programs:** Synthesizes compact Python sizing programs over physical design variables (`gm/Id`, channel lengths, branch currents, compensation ratios) rather than guessing raw device widths.
- **BSIM4 Lookup-Table Sizing & Locked SPICE Harness:** Deterministically inverts electrical targets across 30 pre-characterized BSIM4 corner tables with zero-simulation static ERC filtering, evaluated under locked condition-unit budgets on **SPECTRA-Bench** and **AnalogGym** transfer tasks.

### Links

- **Paper (arXiv):** [arXiv:2612.50620](https://arxiv.org/abs/2612.50620)
- **GitHub Repository:** [github.com/appleweiping/SPECTRA](https://github.com/appleweiping/SPECTRA)
