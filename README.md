# TextView and Switch Delegate

A small UIKit iOS app showing how to use `UITextViewDelegate` together with a `UISwitch` to control and validate text input. It's a simple feedback form: a text view with a character limit, a switch that turns editing on and off, a live character counter, and a submit button.

## Features

- **Character limit:** input is capped at 100 characters, enforced in `textView(_:shouldChangeTextIn:replacementText:)`.
- **Live counter:** shows `count/100` as you type and turns red when you hit the limit.
- **Editing toggle:** the "Allow editing" switch decides whether the text view can be edited. Turning it off dismisses the keyboard and blocks any further input.
- **Focus styling:** the text view's border turns thicker and blue while you're editing, then goes back to gray when you stop.
- **Status messages:** a color-coded label reports what's happening (editing started or ended, editing enabled or disabled, submit result).
- **Submit check:** an empty or whitespace-only entry is rejected. Anything else shows a success message.

## Delegate Methods Used

| Method | Purpose |
| --- | --- |
| `textViewShouldBeginEditing(_:)` | Allows editing only when the switch is on |
| `textViewDidBeginEditing(_:)` | Highlights the border and updates the status |
| `textViewDidEndEditing(_:)` | Restores the border and updates the status |
| `textViewDidChange(_:)` | Updates the character counter |
| `textView(_:shouldChangeTextIn:replacementText:)` | Enforces the 100-character limit and blocks input when editing is disabled |

## Actions

| Action | Trigger | Behavior |
| --- | --- | --- |
| `switchChanged(_:)` | Switch value changed | Turns editing on or off and dismisses the keyboard when off |
| `submitTapped(_:)` | Submit button tapped | Checks the feedback and shows the result |

## Project Structure

```
TextView and Switch Delegate/
├── AppDelegate.swift
├── SceneDelegate.swift
├── ViewController.swift       # All delegate and UI logic
├── Base.lproj/
│   ├── Main.storyboard        # UI layout and outlet/action connections
│   └── LaunchScreen.storyboard
├── Assets.xcassets
└── Info.plist
```

## Requirements

- Xcode with the iOS 27.2 SDK or later
- iOS 27.2+ deployment target
- Swift 5

## Getting Started

1. Open `TextView and Switch Delegate.xcodeproj` in Xcode.
2. Pick an iPhone simulator or a connected device.
3. Build and run (⌘R).

## Author

Maliki Sreeja Reddy
