# StepSleep

An iOS app that reads my Apple Watch steps and sleep from Apple Health and charts them.

**Status:** In progress. Stage 1 (project setup) is done.

## Built with
- Swift and SwiftUI
- HealthKit (coming in Stage 3)
- Swift Charts (coming in Stage 5)

## Roadmap
- [x] Project set up and running on iPhone
- [ ] Swift and SwiftUI basics
- [ ] Ask for Health permissions
- [ ] Read steps (without double-counting iPhone + Watch) and sleep by night
- [ ] Charts
- [ ] Widget and goals

## Problems I solved
- **Wrong project type:** Xcode's quick-start menu created a playground-style project. I used File → New → Project → Choose Template to set it up properly.
- **Personal files in Git:** my Xcode user settings got committed. I added a `.gitignore` and removed them with `git rm --cached`, which taught me that `.gitignore` only affects files Git isn't tracking yet.
