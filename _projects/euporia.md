---
layout: page
title: Euporia
description: Supply-chain verified, collision-aware, receipt-gated capability runtime and skill suite for AI agents.
importance: 2
category: AI Agents & Verification
permalink: /projects/euporia/
---

**Euporia** is a zero-dependency Python 3.10+ capability runtime that enforces supply-chain integrity, deterministic routing, and explicit execution receipts across agent skills and external tools.

### Key Components

- **Merkle Lockfile & Static Trust Gate:** Pins skill bundles with content-addressed lockfiles and statically audits filesystem, process, and network capabilities prior to registration.
- **Contrastive BM25F Margin Router:** Resolves namespace collisions and ambiguous tool intents using field-weighted lexical retrieval with calibrated margin thresholds.
- **Receipt-Gated Execution & MCP Server:** Requires signed approval receipts for side-effecting operations and serves audited capabilities over Stdio MCP alongside a local inspection workbench.

### Links

- **GitHub Repository:** [github.com/appleweiping/Euporia](https://github.com/appleweiping/Euporia)
