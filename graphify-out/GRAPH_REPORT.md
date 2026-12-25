# Graph Report - StepSleep  (2026-12-25)

## Corpus Check
- Corpus is ~762 words - fits in a single context window. You may not need a graph.

## Summary
- 45 nodes · 60 edges · 7 communities (6 shown, 1 thin omitted)
- Extraction: 78% EXTRACTED · 22% INFERRED · 0% AMBIGUOUS · INFERRED: 13 edges (avg confidence: 0.84)
- Token cost: 71,851 input · 0 output

## Community Hubs (Navigation)
- Step Model Logic
- App and UI Shell
- Daily Steps Data Type
- Product Roadmap
- Project Setup and Stack
- Data and UI Separation
- HealthKit Integration

## God Nodes (most connected - your core abstractions)
1. `StepModel` - 12 edges
2. `ContentView` - 5 edges
3. `DaySteps` - 5 edges
4. `HealthKit` - 5 edges
5. `StepModel (data and logic)` - 5 edges
6. `ContentView (screen)` - 5 edges
7. `Roadmap` - 5 edges
8. `.body` - 4 edges
9. `StepSleepApp` - 4 edges
10. `Step and Sleep Reading` - 3 edges

## Surprising Connections (you probably didn't know these)
- `ContentView` --calls--> `StepModel`  [INFERRED]
  StepSleep/ContentView.swift → StepSleep/StepModel.swift
- `.body` --calls--> `ContentView`  [INFERRED]
  StepSleep/StepSleepApp.swift → StepSleep/ContentView.swift
- `StepModel` --references--> `DaySteps`  [EXTRACTED]
  StepSleep/StepModel.swift → StepSleep/DaySteps.swift

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Planned Health Data Flow** — readme_health_permissions, readme_healthkit, readme_step_and_sleep_reading, readme_swift_charts [INFERRED 0.85]

## Communities (7 total, 1 thin omitted)

### Community 0 - "Step Model Logic"
Cohesion: 0.22
Nodes (6): .body, StepModel, .bestDay, .goalReached, .weekAverage, .weekTotal

### Community 1 - "App and UI Shell"
Cohesion: 0.25
Nodes (4): ContentView, StepSleepApp, .body, SwiftUI

### Community 2 - "Daily Steps Data Type"
Cohesion: 0.25
Nodes (3): Foundation, Observation, DaySteps

### Community 3 - "Product Roadmap"
Cohesion: 0.40
Nodes (5): Apple Watch, Roadmap, Step and Sleep Reading, Swift Charts, Widget and Goals

### Community 4 - "Project Setup and Stack"
Cohesion: 0.40
Nodes (5): .gitignore for Xcode User Settings, Observation (@Observable), StepSleep, SwiftUI, Xcode Project Template Setup

### Community 6 - "HealthKit Integration"
Cohesion: 0.67
Nodes (3): Apple Health, Health Permissions, HealthKit

## Knowledge Gaps
- **7 isolated node(s):** `Observation`, `.weekTotal`, `.weekAverage`, `.bestDay`, `.goalReached` (+2 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 15 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **1 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `StepModel` connect `Step Model Logic` to `App and UI Shell`, `Daily Steps Data Type`?**
  _High betweenness centrality (0.283) - this node is a cross-community bridge._
- **Are the 2 inferred relationships involving `ContentView` (e.g. with `StepModel` and `.body`) actually correct?**
  _`ContentView` has 2 INFERRED edges - model-reasoned connections that need verification._
- **What connects `Observation`, `.weekTotal`, `.weekAverage` to the rest of the system?**
  _7 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Why does `ContentView` connect `App and UI Shell` to `Step Model Logic`?**
  _High betweenness centrality (0.175) - this node is a cross-community bridge._
- **Are the 3 inferred relationships involving `HealthKit` (e.g. with `Health Permissions` and `Apple Health`) actually correct?**
  _`HealthKit` has 3 INFERRED edges - model-reasoned connections that need verification._
- **Why does `DaySteps` connect `Daily Steps Data Type` to `Step Model Logic`?**
  _High betweenness centrality (0.100) - this node is a cross-community bridge._