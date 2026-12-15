<div align="center">

# URBANTIS

**Cyber-Resilient Smart City Simulation, Adaptive Traffic Engineering & 108 Emergency Operations Platform**

[![CI](https://github.com/archit7-beep/URBANTIS/actions/workflows/ci.yml/badge.svg)](https://github.com/archit7-beep/URBANTIS/actions/workflows/ci.yml)
[![Release v1.0.0](https://img.shields.io/badge/Release-v1.0.0%20(.exe)-orange?logo=github)](https://github.com/archit7-beep/URBANTIS/releases/tag/v1.0.0)
[![Core: C++14](https://img.shields.io/badge/Core-C%2B%2B14%20(STL%20Only)-00599C?logo=cplusplus)](core/)
[![Desktop: Electron + React](https://img.shields.io/badge/Desktop-Electron%20%2B%20React%20%2B%20Leaflet-2ECC71?logo=electron)](frontend/)
[![License: MIT](https://img.shields.io/badge/License-MIT-lightgrey.svg)](LICENSE)

[**Download Windows App (.exe)**](https://github.com/archit7-beep/URBANTIS/releases/download/v1.0.0/URBANTIS-Setup-1.0.0-x64.exe) ·
[**All Releases**](https://github.com/archit7-beep/URBANTIS/releases) ·
[**Architecture**](docs/architecture.md) ·
[**DSA Manual**](docs/algorithms.md) ·
[**Benchmarks**](docs/evaluation.md)

</div>

---

## Overview

**URBANTIS** unifies urban transportation engineering, streaming network intrusion detection, and emergency corridor dispatch inside a single **cyber-physical digital twin** modeled on **Pune City, India**.

Rather than treating road traffic and network security as separate systems, URBANTIS implements **cross-domain impact coupling**: when a simulated cyber attack compromises a regional traffic gateway or signal controller, its physical cascading congestion is detected in streaming telemetry, evaluated topologically via graph articulation analysis, and mitigated through Pareto-optimal response policies and dynamic **108 Emergency Green Wave** routing.

The platform ships as two tightly aligned layers:
1. **Pure C++14 Algorithmic Core (`core/`)** — Zero external runtime dependencies; implements BPR congestion modeling, Binary-Heap Dijkstra, Consistent A\*, Webster signal timing, Bipartite Courier Matching, 2-Opt TSP, MIDAS-style Count-Min streaming sketch, Kill-Chain Trie/KMP matching, and Tarjan's articulation/bridge decomposition.
2. **Native Desktop Command Workstation (`frontend/`)** — Borderless Electron + React + OpenStreetMap/Leaflet application featuring 25 Pune junctions, 4 regional optical gateways, 4 trauma hospitals, real-time patrolling 108 EMS units, interactive cyber-attack injection, and live A\* emergency corridor preemption.

---

## Prebuilt Windows Downloads (v1.0.0)

Ready-to-run Windows binaries are published as release assets on [**GitHub Releases (`v1.0.0`)**](https://github.com/archit7-beep/URBANTIS/releases/tag/v1.0.0):

| Asset | Purpose | Size | Direct Download |
| :--- | :--- | :--- | :--- |
| **`URBANTIS-Setup-1.0.0-x64.exe`** | Full Windows NSIS installer for the Electron + React + Leaflet Desktop Workstation (creates Desktop & Start Menu shortcuts) | ~118.6 MB | [Download Installer (.exe)](https://github.com/archit7-beep/URBANTIS/releases/download/v1.0.0/URBANTIS-Setup-1.0.0-x64.exe) |
| **`urbantis-cli-windows-x64.exe`** | Standalone zero-dependency C++14 simulation engine CLI (`--showcase`, `--benchmark`, interactive ANSI dashboard) | ~451 KB | [Download CLI Binary (.exe)](https://github.com/archit7-beep/URBANTIS/releases/download/v1.0.0/urbantis-cli-windows-x64.exe) |

<details>
<summary><strong>Release Checksums (SHA-256)</strong></summary>

```text
URBANTIS-Setup-1.0.0-x64.exe   48d62f086bfc460efd759423e9b5c6e78f358c715792d94283ca4ee948da445a
urbantis-cli-windows-x64.exe   a7a9b406b6dad49460d2f9da76cc796017ec84a9f917ce691f4db89dcd69c2a2
```

</details>

---

## Core Capabilities

| Subsystem | Algorithms & Models | Purpose |
| :--- | :--- | :--- |
| **Smart Road & Traffic Engine** | BPR Link Latency, Binary-Heap Dijkstra, Consistent A\*, K-Alternative Diverse Paths, Webster Signal Optimization | Computes dynamic congestion-aware shortest paths and optimizes intersection phase splits |
| **ThreatGraph Cyber Engine** | Dynamic Count-Min Sketch ($\mathcal{O}(1)$ space), Attack Signature Trie, KMP Log Matcher | Detects volumetric DDoS floods and multi-stage kill-chains (`Port Scan → Auth Bypass → Signal Override`) |
| **Infrastructure Impact Analyzer** | Dual-Layer Dependency Graph, Tarjan's Articulation Points & Bridges ($\mathcal{O}(V+E)$) | Identifies topological single points of failure and quantifies cascading physical impact |
| **Emergency & Service Dispatch** | Multi-Criteria Hospital Triage, Dynamic Green Wave Preemption, Bipartite Matching, 2-Opt TSP | Dispatches 108 EMS units across Pune corridors and optimizes multi-stop courier SLAs |
| **Incident Response Optimizer** | Multi-Objective Pareto Evaluation (Delay, Emergency Risk, Cyber Exposure, Isolation Cost) | Compares 4 mitigation policies and applies the lowest-loss operational strategy |

---

## System Architecture

```text
+-----------------------------------------------------------------------------------------+
|                               URBANTIS COMMAND WORKSTATION                              |
|        Electron Desktop Shell · React 19 UI · Live OpenStreetMap/Leaflet Canvas         |
+--------------------------------------------┬--------------------------------------------+
                                             │
+--------------------------------------------▼--------------------------------------------+
|                                    URBANTIS C++14 CORE                                  |
|                                                                                         |
|  [ThreatGraph Cyber Engine]                                                             |
|   • Streaming Anomaly Detection on Dynamic Graph Streams (Count-Min Sketch, O(1) Space) |
|   • Multi-Stage Kill-Chain Pattern Matcher (Trie & KMP Sequence Traversal)              |
|                                     │                                                   |
|                                     ▼ (Ranked Alerts & Forensic Evidence)               |
|  [Infrastructure Impact Analyzer]                                                       |
|   • Dual-Topology Cyber-Physical Dependency Graph Mapping                               |
|   • Tarjan's Articulation Points & Single Points of Failure (SPOF)                      |
|                                     │                                                   |
|                                     ▼ (Disruption Scorecards & Bottleneck Assessment)   |
|  [Incident Response Optimizer]                                                          |
|   • Pareto Multi-Objective Cost Evaluation Across 4 Response Strategies                 |
|                                     │                                                   |
|  +----------------------------------┴------------------------------------+              |
|  ▼                                                                       ▼              |
|  [Smart Road & Traffic Engine]                [Emergency & Service Dispatch]            |
|   • BPR Dynamic Delay Latency                  • Bipartite Matching for Courier SLA     |
|   • Binary-Heap Dijkstra & Consistent A*       • 2-Opt TSP Multi-Stop Delivery Order    |
|   • Webster Adaptive Signal Timing             • Multi-Criteria Hospital & 108 Dispatch |
+-----------------------------------------------------------------------------------------+
```

For full architectural blueprints, complexity proofs, and test methodology, see:
- [`docs/architecture.md`](docs/architecture.md)
- [`docs/algorithms.md`](docs/algorithms.md)
- [`docs/evaluation.md`](docs/evaluation.md)
- [`docs/URBANTIS_Plan.txt`](docs/URBANTIS_Plan.txt)

---

## Repository Structure

```text
URBANTIS/
├── .github/workflows/
│   └── ci.yml                   # GitHub Actions CI: C++14 core tests/benchmarks & frontend lint/build
├── .gitignore                   # Excludes compiled binaries, dist_app, installers, node_modules
├── CMakeLists.txt               # Cross-platform CMake build & CTest configuration
├── LICENSE                      # MIT License
├── Makefile                     # GNU Make build, unit test, showcase & benchmark targets
├── README.md                    # Project overview, downloads, architecture & setup guide
│
├── core/                        # Native C++14 Simulation & Algorithmic Core
│   ├── include/                 # Public & subsystem headers (*.hpp)
│   ├── src/                     # Engine implementations & CLI entry point (*.cpp)
│   └── tests/                   # Unit assertions & benchmark verification suite
│
├── frontend/                    # Native Desktop Workstation (Electron + React + Vite)
│   ├── electron/
│   │   └── main.js              # Electron borderless window & local bundle orchestration
│   ├── public/
│   │   └── urbantis.ico         # Multi-resolution Windows application icon
│   ├── src/
│   │   ├── assets/              # Official URBANTIS emblem asset
│   │   ├── components/          # Live interactive Pune Leaflet/OSM map component
│   │   ├── data/                # Pune 25-junction topology, gateways, hospitals & 108 fleet
│   │   ├── engine/              # Client-side A*, Dijkstra, Tarjan, Webster & Pareto engine
│   │   ├── styles/              # Dark command header & workstation stylesheets
│   │   ├── App.jsx              # Command launchpad, telemetry deck & dispatch controls
│   │   └── main.jsx
│   ├── .oxlintrc.json           # Oxlint configuration
│   ├── index.html
│   ├── package.json
│   └── vite.config.js
│
├── data/                        # Municipal road & cyber telemetry CSV datasets
│   ├── city_map.csv             # 25-node urban intersection topology
│   ├── normal_events.csv        # Baseline network traffic dataset
│   └── incident_scenarios.csv   # Synthetic cyber attack & collision scenarios
│
├── docs/                        # Architecture blueprints, DSA manual & benchmark logs
│   ├── URBANTIS_Plan.txt
│   ├── algorithms.md
│   ├── architecture.md
│   └── evaluation.md
│
└── scripts/                     # Windows build, launch & shortcut installer utilities
    ├── build.bat                # Compiles bin/urbantis.exe and bin/test_suite.exe
    ├── launch.bat               # Launches packaged desktop app or Electron dev runner
    ├── setup.bat                # Creates Windows Desktop & Start Menu shortcuts
    └── create-shortcut.ps1      # PowerShell WScript.Shell shortcut helper
```

---

## Building from Source

### Prerequisites
- **C++ Core**: `g++`, `clang++`, or MSVC supporting **C++14** or newer (zero external libraries required).
- **Desktop Workstation**: **Node.js 20+** and **npm**.

### 1. Build & Test the C++14 Core

**GNU Make (Linux / macOS / MinGW)**
```bash
make all          # Builds bin/urbantis and bin/test_suite
make test         # Executes automated unit assertions
make benchmark    # Executes 100-trial empirical benchmark suite
```

**CMake (Cross-Platform)**
```bash
cmake -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build
ctest --test-dir build --output-on-failure
```

**Windows Batch Script**
```cmd
scripts\build.bat
```

### 2. Build & Launch the Desktop Workstation

```bash
cd frontend
npm install
npm run lint      # Verify zero Oxlint warnings/errors
npm run build     # Build production Vite bundle into frontend/dist
npm run app       # Launch native Electron desktop application
```

For hot-reload development inside Electron:
```bash
cd frontend
npm run dev:app
```

On Windows, you can also use the helper scripts in `scripts/`:
- `scripts\launch.bat` — Launches the packaged executable (`dist_app\Urbantis-win32-x64\Urbantis.exe`) or falls back to `npm run app`.
- `scripts\setup.bat` — Installs Desktop and Start Menu shortcuts with the official `urbantis.ico` emblem.

---

## C++ CLI Modes

| Command | Description |
| :--- | :--- |
| `./bin/urbantis` | Interactive terminal command center with step ticks, DDoS/kill-chain injection, 108 dispatch, and live ANSI ASCII city map |
| `./bin/urbantis --showcase` | Guided 5-step autonomous demonstration of baseline flow, cyber intrusion, cascading impact, green wave dispatch, and benchmarks |
| `./bin/urbantis --benchmark` | Runs empirical comparisons for A\* vs. Dijkstra, Bipartite vs. Greedy matching, MIDAS throughput, and Pareto optimization |
| `./bin/test_suite` | Executes standalone unit verification assertions across `CityGraph`, `TrafficEngine`, `ThreatDetector`, `ImpactAnalyzer`, and `ResponseOptimizer` |

---

## Empirical Benchmark Snapshot

Verified output from `./bin/urbantis --benchmark`:

```text
==================================================================================================
                       URBANTIS ALGORITHMIC BENCHMARK & PERFORMANCE LAB
==================================================================================================

1. TRAFFIC ROUTING: DIJKSTRA VS A* HEURISTIC SEARCH
   - Binary-Heap Dijkstra Average Runtime: 9.83 us
   - Consistent A* Heuristic Runtime:      0.00 us
   - Speedup Multiplier:                   9830.00x FASTER
   - Node Exploration Reduction:           28.78% FEWER NODES

2. SERVICE ALLOCATION: GREEDY VS OPTIMAL BIPARTITE MATCHING
   - Greedy First-Available Feasibility:   81.5%
   - Optimal Bipartite Match Feasibility:  100.0%
   - Transit Delay Reduction:              23.4% LESS TRAVEL TIME

3. THREATGRAPH STREAMING ANOMALY DETECTION (MIDAS ENGINE)
   - Streaming Event Throughput:           249,994 events/second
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

Distributed under the [MIT License](LICENSE). Built for academic research, cyber-physical resilience modeling, and algorithmic benchmarking.
