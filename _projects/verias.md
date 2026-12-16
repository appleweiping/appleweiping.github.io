---
layout: page
title: VERIAS
description: Verifier-guided SPICE-to-xschem analog schematic compiler with closed-loop ngspice verification and Virtuoso SKILL export.
importance: 1
category: Analog & AMS EDA
permalink: /projects/verias/
---

**VERIAS** (*Verifier-Guided Editor-Native Realization for Isomorphic Analog Schematics*) is a neuro-symbolic analog EDA compiler developed at the University of Minnesota (with Subhadip Ghosh and Prof. Sachin S. Sapatnekar).

### Technical Overview

- **SPICE-to-`xschem` Realization:** Translates flat and hierarchical SPICE netlists (`.sp` / `.cir`) directly into convention-faithful native `xschem 3.4.4` schematics (`.sch`) with explicit current-flow orientation, differential symmetry placement, and orthogonal wire routing.
- **Closed-Loop LVS & Electrical Verification:** Certifies graph isomorphism and pin grounding against the source netlist, validates operating points and AC/transient responses in `ngspice 42`, and exports SKILL scripts for Cadence Virtuoso across 40 multi-stage analog topologies.
