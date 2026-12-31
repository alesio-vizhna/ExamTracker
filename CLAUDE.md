# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Overview

ExamTracker is a SwiftUI app for iPhone and iPad (deployment target iOS 27.2, Xcode 27.2), with no third-party dependencies. It is at an early stage: `ExamTrackerApp` shows `ContentView`: a title and a list of `Course` values (`Course.swift`: name, exam date, room) sorted by exam date. Each row shows the room, date, time and a countdown refreshed every second with `TimelineView`. The courses are a temporary hardcoded array with placeholder dates and rooms. There is no persistence yet.

## Commands

Build for the simulator:

```sh
xcodebuild -project ExamTracker.xcodeproj -scheme ExamTracker -configuration Debug \
  -destination 'platform=iOS Simulator,name=iPhone 18 Pro' -derivedDataPath build build
```

Install and launch that build:

```sh
xcrun simctl boot 'iPhone 18 Pro'   # errors harmlessly if already booted
open -a Simulator
xcrun simctl install booted build/Build/Products/Debug-iphonesimulator/ExamTracker.app
xcrun simctl launch booted com.alesio.ExamTracker
```

Pass `-configuration Debug` explicitly, because the project's default configuration is Release.

There is no test target and no linter or formatter configured, so `xcodebuild test` will not work until a test target is added.

## Project configuration

- The project definition is `ExamTracker.xcodeproj/project.xcproj`, a JSON-style file, not the traditional `project.pbxproj`.
- `ExamTracker/` is a folder reference with target membership: new source files and resources placed there are built automatically, without editing the project file.
- `SWIFT_DEFAULT_ACTOR_ISOLATION = MainActor` and `SWIFT_APPROACHABLE_CONCURRENCY` are on (Swift 5 language mode). Unannotated declarations are main-actor isolated, so code meant to run off the main actor must say so (`nonisolated`, `@concurrent`).
- `SWIFT_UPCOMING_FEATURE_MEMBER_IMPORT_VISIBILITY` is on: each file must import the modules whose members it uses.

## Language

User-facing text is written in Greek, directly in the views. The project's development localization is `en` and there is no string catalog. Dates and times follow the Greek locale, forced in `ContentView` with `.environment(\.locale, Locale(identifier: "el_GR"))`.


## How to work with me

- Reply in Greek.
- This is a learning project: explain what you do and why, in small steps.
- Do not write or edit Swift code unless I explicitly ask. Give me the next step and review my code.
- Show a plan before changing any file.
- Never run `git add`, `git commit` or `git push`. Suggest a commit message and I will run git myself.
