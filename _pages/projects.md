---
layout: page
title: projects
permalink: /projects/
description: Research systems, EDA compilers, and university and open-course engineering implementations.
nav: true
nav_order: 3
display_categories:
  - AI Agents & Verification
  - Analog & AMS EDA
  - Generative Recommendation
  - Vision, Remote Sensing & Astrophysics
horizontal: false
---

<!-- pages/projects.md -->
<div class="projects">
{% if site.enable_project_categories and page.display_categories %}
  {% for category in page.display_categories %}
  <a id="{{ category | slugify }}" href=".#{{ category | slugify }}">
    <h2 class="category">{{ category }}</h2>
  </a>
  {% assign categorized_projects = site.projects | where: "category", category %}
  {% assign sorted_projects = categorized_projects | sort: "importance" %}
  {% if page.horizontal %}
  <div class="container">
    <div class="row row-cols-1 row-cols-md-2">
    {% for project in sorted_projects %}
      {% include projects_horizontal.liquid %}
    {% endfor %}
    </div>
  </div>
  {% else %}
  <div class="row row-cols-1 row-cols-md-3">
    {% for project in sorted_projects %}
      {% include projects.liquid %}
    {% endfor %}
  </div>
  {% endif %}
  {% endfor %}
{% endif %}
</div>

<hr class="mt-5 mb-4">

<h2 id="coursework">University & Open-Course Engineering</h2>

<p>
  Selected team engineering projects from university coursework alongside from-scratch systems, compiler, hardware, and machine-learning implementations from open university curricula.
</p>

<h3 class="h5 mt-4">Operating Systems, Networking & Distributed Systems</h3>
<ul>
  <li><a href="https://github.com/appleweiping/mit-6824-raft" target="_blank" rel="noopener noreferrer"><strong>Distributed Consensus & Sharded KV (MIT 6.824 / 6.5840)</strong></a> — Go implementation of MapReduce, Raft leader election, log replication, persistence, snapshotting, fault-tolerant KV, and sharded KV passing official test suites.</li>
  <li><a href="https://github.com/appleweiping/xv6-labs" target="_blank" rel="noopener noreferrer"><strong>xv6 RISC-V Kernel Extensions (MIT 6.S081 / 6.1810)</strong></a> — Page tables, traps, copy-on-write <code>fork</code>, user-level threads, e1000 network driver, fine-grained locking, file system, and <code>mmap</code> in C.</li>
  <li><a href="https://github.com/appleweiping/cs162-pintos" target="_blank" rel="noopener noreferrer"><strong>Pintos Operating System Kernel (UC Berkeley CS 162)</strong></a> — Priority scheduling, user-program syscall handling, virtual memory, and extensible file-system implementation in C.</li>
  <li><a href="https://github.com/appleweiping/OS-project" target="_blank" rel="noopener noreferrer"><strong>POSIX Concurrency & IPC Router/Worker System</strong></a> — University operating-systems team project in C implementing synchronized traffic-intersection threads, POSIX message-queue routing, and ordered producer-consumer pipelines.</li>
  <li><a href="https://github.com/appleweiping/cs144-tcp" target="_blank" rel="noopener noreferrer"><strong>TCP/IP Network Stack (Stanford CS 144)</strong></a> — Modern C++ byte stream, stream reassembler, sliding-window TCP sender/receiver, ARP network interface, and IP router.</li>
  <li><a href="https://github.com/appleweiping/cs149-parallel" target="_blank" rel="noopener noreferrer"><strong>Parallel Computing Workloads (CMU 15-418 / Stanford CS 149)</strong></a> — SIMD (ISPC), pthreads, OpenMP, and CUDA parallel renderer and prefix-scan implementations.</li>
  <li><a href="https://github.com/appleweiping/stanford-cs110-syscore" target="_blank" rel="noopener noreferrer"><strong>Systems Core & Multiprocessing (Stanford CS 110)</strong></a> — C++ Unix v6 filesystem reader, job-control shell, thread pool, caching HTTP proxy, and MapReduce runtime.</li>
  <li><a href="https://github.com/appleweiping/kaist-cs431-concurrent-rust" target="_blank" rel="noopener noreferrer"><strong>Lock-Free Concurrent Data Structures in Rust (KAIST CS 431)</strong></a> — Hazard pointers, lock-free queues/stacks, and concurrent hash maps passing stress tests in safe/unsafe Rust, paired with <a href="https://github.com/appleweiping/cs110l-rust" target="_blank" rel="noopener noreferrer">Stanford CS 110L</a> (<code>ptrace</code> debugger and async load balancer).</li>
</ul>

<h3 class="h5 mt-4">Compilers, Databases & Software Engineering</h3>
<ul>
  <li><a href="https://github.com/appleweiping/cmu-15445-bustub" target="_blank" rel="noopener noreferrer"><strong>BusTub Relational Storage & Query Engine (CMU 15-445)</strong></a> — C++ buffer pool manager, B+ tree index, volcano query executors, and concurrency control.</li>
  <li><strong>RedBase & RookieDB Relational DBMS</strong> (<a href="https://github.com/appleweiping/stanford-cs346-db" target="_blank" rel="noopener noreferrer">Stanford CS 346</a> / <a href="https://github.com/appleweiping/cs186-rookiedb" target="_blank" rel="noopener noreferrer">UC Berkeley CS 186</a>) — Paged storage, B+ trees, cost-based join optimization, multigranularity locking, and ARIES crash recovery in C++ and Java.</li>
  <li><a href="https://github.com/appleweiping/kaist-cs420" target="_blank" rel="noopener noreferrer"><strong>KECC C-to-RISC-V Optimizing Compiler in Rust (KAIST CS 420)</strong></a> — C parser, SSA IR lowering, register allocation, dead-code/constant-propagation passes, and RISC-V assembly codegen.</li>
  <li><strong>Cool & SysY Compilers</strong> (<a href="https://github.com/appleweiping/stanford-cs143-cool" target="_blank" rel="noopener noreferrer">Stanford CS 143</a> / <a href="https://github.com/appleweiping/pku-sysy-compiler" target="_blank" rel="noopener noreferrer">PKU SysY</a>) — End-to-end lexing, parsing, static type checking, IR lowering, and MIPS / RISC-V target code generation.</li>
  <li><a href="https://github.com/appleweiping/nju-software-analysis" target="_blank" rel="noopener noreferrer"><strong>Static Program Analysis on Tai-e (NJU Software Analysis)</strong></a> — Interprocedural dataflow, class-hierarchy call graphs, context-sensitive pointer analysis, and taint tracking in Java.</li>
  <li><a href="https://github.com/appleweiping/IndexSail" target="_blank" rel="noopener noreferrer"><strong>IndexSail Search & WAND Retrieval Engine in Safe Rust</strong></a> — Zero-unsafe Rust inverted index implementing BM25, WAND, Block-Max WAND, MaxScore, interpolative posting codecs, and TREC evaluation harnesses.</li>
  <li><a href="https://github.com/appleweiping/uml-class-diagram-tool" target="_blank" rel="noopener noreferrer"><strong>JavaFX UML Class-Diagram Editor</strong></a> — University software-engineering team project featuring live structural validation, command-pattern undo/redo, XML persistence, and PNG/JPEG export.</li>
</ul>

<h3 class="h5 mt-4">Computer Architecture, Embedded Hardware & Electrical Engineering</h3>
<ul>
  <li><a href="https://appleweiping.github.io/eediy/" target="_blank" rel="noopener noreferrer"><strong>EEDIY: Bilingual Electrical & Computer Engineering Self-Learning Guide</strong></a> (<a href="https://github.com/appleweiping/eediy" target="_blank" rel="noopener noreferrer">GitHub</a>) — 260+ page bilingual open-curriculum handbook spanning 17 ECE chapters, 95 vetted open university courses, and 14 practical guides for SKY130/OpenROAD silicon tapeout, formal verification, high-speed PCBs, signals, RF, robotics, and power electronics.</li>
  <li><a href="https://github.com/appleweiping/Embedded-Cry-Detection-and-Soothing-System" target="_blank" rel="noopener noreferrer"><strong>Multi-Board PYNQ-Z2 Embedded Sensing & Control System</strong></a> — University embedded-systems team project coordinating acoustic detection, heart-rate sensing, decision logic, and motor actuation across four PYNQ-Z2 boards with a desktop control simulator.</li>
  <li><a href="https://github.com/appleweiping/venus-basestation" target="_blank" rel="noopener noreferrer"><strong>Multi-Robot Exploration Base Station</strong></a> — University engineering team project implementing MQTT/JSONL telemetry ingestion, live spatial mapping, and mission-control command dispatch for autonomous rovers.</li>
  <li><a href="https://github.com/appleweiping/Autonomous-Robotics-Project" target="_blank" rel="noopener noreferrer"><strong>ROS 2 Multi-Robot Survey & Actuation Package</strong></a> — University robotics team project coordinating waypoint soil-sensing navigation with three specialized actuation robots in ROS 2.</li>
  <li><strong>Processor Design & Computer Architecture</strong> (<a href="https://github.com/appleweiping/ethz-ddca" target="_blank" rel="noopener noreferrer">ETH Zurich DDCA</a> / <a href="https://github.com/appleweiping/cs61c" target="_blank" rel="noopener noreferrer">UC Berkeley CS 61C</a> / <a href="https://github.com/appleweiping/nand2tetris" target="_blank" rel="noopener noreferrer">Nand2Tetris</a>) — SystemVerilog and pipelined RISC-V / MIPS datapaths, SIMD/OpenMP matrix kernels, and full hardware-to-compiler stack from logic gates.</li>
  <li><strong>Signals, Systems & Information Devices</strong> (<a href="https://github.com/appleweiping/ucb-ee16ab" target="_blank" rel="noopener noreferrer">UC Berkeley EE 16A/B</a> / <a href="https://github.com/appleweiping/ucb-ee120-signals" target="_blank" rel="noopener noreferrer">EE 120</a>) — Computational imaging, GPS correlation localization, Kalman tracking, LQR feedback control, and spectral signal processing.</li>
</ul>

<h3 class="h5 mt-4">ML Systems, Deep Learning & Computer Graphics</h3>
<ul>
  <li><a href="https://github.com/appleweiping/needle-dl-system" target="_blank" rel="noopener noreferrer"><strong>Needle Deep Learning Framework (CMU 10-414 / 714)</strong></a> — Reverse-mode automatic differentiation, custom NDArray tensor backend, neural operators, optimizers, CNNs, and sequence models from scratch.</li>
  <li><strong>Machine Learning Compilation & LLM Systems</strong> (<a href="https://github.com/appleweiping/mlc-exercises" target="_blank" rel="noopener noreferrer">MLC Apache TVM</a> / <a href="https://github.com/appleweiping/cmu11868-llm-systems" target="_blank" rel="noopener noreferrer">CMU 11-868</a> / <a href="https://github.com/appleweiping/tinyml-efficient-dl" target="_blank" rel="noopener noreferrer">MIT 6.5940 TinyML</a>) — TensorIR schedule transformations, attention/memory optimizations, structured pruning, and low-bit quantization.</li>
  <li><strong>Deep RL, Generative SDEs, NLP & Vision</strong> (<a href="https://github.com/appleweiping/cs285-deep-rl" target="_blank" rel="noopener noreferrer">UCB CS 285</a> / <a href="https://github.com/appleweiping/flow-matching-6s184" target="_blank" rel="noopener noreferrer">MIT 6.S184</a> / <a href="https://github.com/appleweiping/cs224n-nlp" target="_blank" rel="noopener noreferrer">Stanford CS 224n</a> / <a href="https://github.com/appleweiping/cs231n-assignments" target="_blank" rel="noopener noreferrer">CS 231n</a>) — Actor-critic/model-based RL, flow matching & score-based diffusion, span-corruption Transformers, and vision backbones.</li>
  <li><strong>Physically Based Rendering & Simulation</strong> (<a href="https://github.com/appleweiping/games101" target="_blank" rel="noopener noreferrer">GAMES101</a> / <a href="https://github.com/appleweiping/games202" target="_blank" rel="noopener noreferrer">GAMES202</a> / <a href="https://github.com/appleweiping/games103" target="_blank" rel="noopener noreferrer">GAMES103</a> / <a href="https://github.com/appleweiping/cmu-15462-scotty3d" target="_blank" rel="noopener noreferrer">CMU 15-462 Scotty3D</a>) — C++ software rasterization, half-edge mesh subdivision/QEM, BVH Monte Carlo path tracing, PCSS/SSAO/PRT real-time shading, and FEM/cloth/fluid physics simulation.</li>
</ul>
