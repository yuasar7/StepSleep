# StepSleep

An iOS app that reads my Apple Watch steps and sleep from Apple Health and charts them.

**Status:** In progress. Stage 1 (project setup) is done; Stage 2 (Swift and SwiftUI basics) is underway.

## Built with
- Swift and SwiftUI
- Observation (`@Observable`) for the data model
- HealthKit (coming in Stage 3)
- Swift Charts (coming in Stage 5)

## Project structure
StepSleep/
├── StepModel.swift    – data and logic (no UI code)
└── ContentView.swift  – the screen; only displays the model's data

## Roadmap
- [x] Project set up and running on iPhone
- [ ] Swift and SwiftUI basics *(in progress: state, buttons and a separate data model done)*
- [ ] Ask for Health permissions
- [ ] Read steps (without double-counting iPhone + Watch) and sleep by night
- [ ] Charts
- [ ] Widget and goals

## Problems I solved
- **Wrong project type:** Xcode's quick-start menu created a playground-style project. I used File → New → Project → Choose Template to set it up properly.
- **Personal files in Git:** my Xcode user settings got committed. I added a `.gitignore` and removed them with `git rm --cached`, which taught me that `.gitignore` only affects files Git isn't tracking yet.
- **Separating data from UI:** I moved the step data and logic out of the view into an `@Observable` model, so the screen only displays data and HealthKit can be plugged in later without rewriting the UI.
- **Magic numbers:** the step goal was hard-coded in two places. I made it a single named constant (`goal`) so the screen and the logic can't disagree.
