---
layout: page
title: Aletheia
description: Provenance-bound incremental epistemic knowledge compiler and submodular context engine for AI agents.
importance: 1
category: AI Agents & Verification
permalink: /projects/aletheia/
---

**Aletheia** is a zero-dependency Python 3.10+ epistemic knowledge compiler and context-budgeting engine for long-horizon AI agent workflows.

### Key Components

- **Tarjan-SCC Merkle DAG Compiler:** Incrementally compiles raw documents, observations, and tool traces into content-addressed claim graphs while isolating cyclic dependencies via strongly connected components.
- **Contradiction & Provenance Verifier:** Tracks source spans and derivation lineage for every compiled assertion and flags incompatible claims before context assembly.
- **Submodular Context Engine & Stdio MCP:** Selects diversity-aware, provenance-backed evidence subsets under strict token budgets and exposes compilation, query, and inspection interfaces over Stdio MCP and a browser workbench.

### Links

- **GitHub Repository:** [github.com/appleweiping/Aletheia](https://github.com/appleweiping/Aletheia)
