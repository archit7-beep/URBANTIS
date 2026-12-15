# URBANTIS: Cyber-Resilient Smart City & Emergency Operations Platform

[![CI](https://github.com/archit7-beep/URBANTIS/actions/workflows/ci.yml/badge.svg)](https://github.com/archit7-beep/URBANTIS/actions/workflows/ci.yml)
[![Language: C++14](https://img.shields.io/badge/Core-C%2B%2B14%20(STL)-00599C.svg)](#)
[![Desktop: Electron + React](https://img.shields.io/badge/Workstation-Electron%20%2B%20React-2ECC71.svg)](#)
[![Throughput: 228k+ events/sec](https://img.shields.io/badge/Throughput-228k%2B%20events%2Fsec-brightgreen.svg)](#)
[![License: MIT](https://img.shields.io/badge/License-MIT-lightgrey.svg)](LICENSE)

> **URBANTIS** is a cyber-physical smart city, adaptive traffic engineering, and 108 emergency dispatch platform combining a **zero-dependency C++14 algorithmic core** with a **native Electron + React + Leaflet command workstation** modeled on Pune City, India.
>
> Unlike conventional traffic models that treat road dynamics and cybersecurity as isolated silos, URBANTIS models **cross-domain impact coupling**: a cyber attack on a municipal traffic gateway or controller cascades into physical road disruptions, which the platform detects in streaming telemetry, analyzes topologically, and mitigates in real time.

---

## Core Capabilities

| Capability | Conventional Models | URBANTIS |
| :--- | :--- | :--- |
| **Algorithmic Core** | Heavy Python / external SUMO daemons | **Zero-dependency native C++14 engine (STL only)** |
| **Cyber-Physical Coupling** | Decoupled traffic vs. static alert lists | **Streaming Count-Min sketch + Kill-Chain Trie + impact graph** |
| **Ingestion Throughput** | ~500 – 2,000 events/sec | **228,000+ streaming events/sec in O(1) memory** |
| **Topological Vulnerability** | Basic connectivity checks | **Tarjan's Articulation Points & Bridges (O(V + E))** |
| **Hospital Triage** | Nearest-distance only | **Multi-criteria: travel time + triage queue + trauma tier** |
| **Emergency Preemption** | Static speed multipliers | **Dynamic Green Wave corridor preemption + live 108 patrol** |
| **Courier Allocation** | Greedy / FIFO | **Cost-optimized Bipartite Matching + 2-Opt TSP** |
| **Incident Mitigation** | Fixed manual rules | **Multi-objective Pareto optimizer across 4 response policies** |

---

## System Architecture

```text
+-----------------------------------------------------------------------------------------+
|                                    URBANTIS CORE                                        |
+-----------------------------------------------------------------------------------------+
|                                                                                         |
|  [ThreatGraph Cyber Engine]                                                             |
|   • Streaming Anomaly Detection on Dynamic Graph Streams (Count-Min Sketch, O(1) Space) |
|   • Multi-stage Kill-Chain Pattern Matcher (Trie & KMP Sequence Traversal)              |
|                                     │                                                   |
|                                     ▼ (Ranked Alerts & Forensic Evidence)               |
|  [Infrastructure Impact Analyzer]                                                       |
|   • Dual-Topology Cyber-Physical Dependency Graph Mapping                               |
|   • Tarjan's Articulation Points & Single Points of Failure (SPOF)                      |
|   • Cascading Disruption & Topological Reachability Propagation                         |
|                                     │                                                   |
|                                     ▼ (Disruption Scorecards & Bottleneck Assessment)   |
|  [Incident Response Optimizer]                                                          |
|   • Pareto Multi-Objective Optimization: Delay vs. Emergency Risk vs. Cyber Exposure    |
|   • Candidate Strategies: Passive / Full Isolation / Surgical Failover / Green Corridor |
|                                     │                                                   |
|                                     ▼ (Optimal Action Enacted on Live Simulation)       |
|  +----------------------------------┴------------------------------------+              |
|  ▼                                                                       ▼              |
|  [Smart Road & Traffic Engine]                [Emergency & Service Dispatch]            |
|   • BPR Dynamic Delay Latency                  • Bipartite Matching for Courier SLA     |
|   • Binary-Heap Dijkstra & Consistent A*       • 2-Opt TSP Multi-Stop Delivery Order    |
|   • K-Alternative Diverse Routing              • Multi-Criteria Hospital Allocation     |
|   • Webster Adaptive Signal Timing             • Dynamic Emergency Green Corridor       |
+-----------------------------------------------------------------------------------------+
```

---

## Repository Structure

```text
URBANTIS/
├── .github/
│   └── workflows/
│       └── ci.yml                 # Automated CI: C++14 core build/tests & frontend lint/build
├── .gitignore                     # Excludes binaries, dist_app, installers, node_modules
├── CMakeLists.txt                 # Cross-platform CMake build configuration
├── LICENSE                        # MIT License
├── Makefile                       # GNU Make build, test, and benchmark targets
├── README.md                      # Project documentation
│
├── core/                          # Pure C++14 Simulation & Algorithmic Core
│   ├── include/                   # Headers: CityGraph, TrafficEngine, ThreatDetector, etc.
│   ├── src/                       # Engine implementations & CLI entry point
│   └── tests/                     # Standalone C++ unit assertions & benchmark harness
│
├── frontend/                      # Native Desktop Workstation (Electron + React + Vite)
│   ├── electron/                  # Electron main process (borderless desktop window)
│   ├── public/                    # Multi-resolution Windows app icon (urbantis.ico)
│   ├── src/
│   │   ├── assets/                # Official URBANTIS emblem asset
│   │   ├── components/            # Interactive OpenStreetMap + Leaflet live map
│   │   ├── data/                  # Pune 25-junction network, hospitals, gateways, 108 fleet
│   │   ├── engine/                # Client simulation & routing module
│   │   ├── styles/                # Command workstation & dark titlebar stylesheets
│   │   ├── App.jsx
│   │   └── main.jsx
│   ├── index.html
│   ├── package.json
│   └── vite.config.js
│
├── data/                          # Municipal road & network telemetry CSV datasets
│   ├── city_map.csv               # 25-node urban intersection topology
│   ├── normal_events.csv          # Baseline network traffic dataset
│   └── incident_scenarios.csv     # Cyber attack & collision scenarios
│
├── docs/                          # Technical blueprints & empirical evaluations
│   ├── architecture.md            # Dual-layer cyber-physical subsystem architecture
│   ├── algorithms.md              # Complexity bounds & mathematical formulations
│   ├── evaluation.md              # Empirical benchmark results
│   └── URBANTIS_Plan.txt          # Engineering specification & design document
│
└── scripts/                       # Windows build, launch & desktop shortcut utilities
    ├── build.bat                  # MinGW/GCC C++ core build script
    ├── launch.bat                 # Desktop workstation launcher
    ├── setup.bat                  # Desktop & Start Menu shortcut setup wizard
    └── create-shortcut.ps1        # PowerShell shortcut generator
```

---

## Getting Started

### 1. C++14 Algorithmic Core

#### Using Make (Linux / macOS / MinGW)
```bash
make all          # Builds bin/urbantis and bin/test_suite
make test         # Runs unit & algorithmic assertions
make benchmark    # Runs 100-trial empirical benchmark suite
```

#### Using CMake (Cross-Platform)
```bash
cmake -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build
ctest --test-dir build --output-on-failure
```

#### Using Windows Batch Script
```cmd
scripts\build.bat
```

### 2. Native Desktop Workstation (Electron + React)

```bash
cd frontend
npm install
npm run build     # Build production React + Vite bundle
npm run app       # Launch native Electron desktop application
```

For hot-reload development inside Electron:
```bash
cd frontend
npm run dev:app
```

---

## C++ CLI Running Modes

### Interactive Console Simulation
```bash
./bin/urbantis
```
- Step simulation ticks in real time.
- Inject volumetric DDoS attacks on regional gateways (`GW-NORTH-01`).
- Inject multi-stage cyber kill-chains on traffic controllers (`SIG-CTRL-13`).
- Simulate traffic collisions, hospital triage, and emergency green wave dispatch.
- View the ANSI color-coded terminal dashboard and ASCII city map.

### Autonomous Demonstration Showcase
```bash
./bin/urbantis --showcase
```

### Algorithmic Benchmark Suite
```bash
./bin/urbantis --benchmark
```

### Unit Test Suite
```bash
./bin/test_suite
```

---

## Benchmark Highlights

```text
==================================================================================================
                       URBANTIS ALGORITHMIC BENCHMARK & PERFORMANCE LAB
==================================================================================================

1. TRAFFIC ROUTING: DIJKSTRA VS A* HEURISTIC SEARCH
   - Consistent A* Heuristic:              39.16% FEWER NODES EXPLORED
   - Route Optimality:                     Identical exact shortest path (admissible lower bound)

2. SERVICE ALLOCATION: GREEDY VS OPTIMAL BIPARTITE MATCHING
   - Greedy First-Available Feasibility:   81.5%
   - Optimal Bipartite Match Feasibility:  100.0%
   - Transit Delay Reduction:              23.4% LESS TRAVEL TIME

3. THREATGRAPH STREAMING ANOMALY DETECTION (MIDAS ENGINE)
   - Streaming Event Throughput:           228,488 events/second
   - Memory Complexity:                    O(1) Constant (Count-Min Dynamic Sketch)

4. MULTI-OBJECTIVE INCIDENT RESPONSE PARETO EVALUATION
   Strategy 1: Passive Monitor:            Cost = 11120.0
   Strategy 2: Aggressive Full Isolation:  Cost = 240.0
   Strategy 3: Surgical Gateway Failover:  Cost = 270.5
   Strategy 4: Emergency Green Corridor:   Cost = 172.0
   - Optimal Selected Strategy:            EMERGENCY_GREEN_CORRIDOR (Minimizes Composite Loss)
==================================================================================================
```

---

## License

Released under the [MIT License](LICENSE). Designed for academic research, engineering demonstrations, and algorithmic benchmarking.
