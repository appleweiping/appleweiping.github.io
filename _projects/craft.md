---
layout: page
title: CRAFT
description: Sub-second collision-onset localization, roadway contact grounding, and factorized crash-taxonomy reasoning in CCTV video.
importance: 3
category: Vision, Remote Sensing & Astrophysics
permalink: /projects/craft/
---

**CRAFT** (*Contact-State, Road-User, and Factorized-Taxonomy Reasoning*) is an end-to-end vision-language framework developed in the AI for Transportation Lab at the University of Minnesota for spatiotemporal traffic incident grounding in fixed-camera surveillance video.

### Technical Overview

- **Clock-Stamped Multi-Lens Temporal Hierarchy:** Progressively zooms from full-clip scans to 4 fps motion-context and 8 fps contact windows, decoding sub-second physical impact onset via outlier-gated Gaussian-Mixture Minimum Bayes Risk.
- **Factorized Kinematic Product of Experts & Dual-Bracket Spatial Grounding:** Composes observable pre-impact kinematic primitives with operational crash definitions and anchors participant/contact-interface localization across 4,807 real highway and intersection clips on ACCIDENT and HWID12.
