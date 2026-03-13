# CAAutoFillTextField

[![CI Status](https://img.shields.io/travis/chandanankush/CAAutoFillTextField.svg?style=flat)](https://travis-ci.org/chandanankush/CAAutoFillTextField)
[![Version](https://img.shields.io/cocoapods/v/CAAutoFillTextField.svg?style=flat)](https://cocoapods.org/pods/CAAutoFillTextField)
[![License](https://img.shields.io/cocoapods/l/CAAutoFillTextField.svg?style=flat)](https://cocoapods.org/pods/CAAutoFillTextField)
[![Platform](https://img.shields.io/cocoapods/p/CAAutoFillTextField.svg?style=flat)](https://cocoapods.org/pods/CAAutoFillTextField)

`CAAutoFillTextField` is a SwiftUI autocomplete text field for iOS. It filters a local data source as the user types and shows matching suggestions in a dropdown list.

## Recent Changes

Changes made during the last week:

- Migrated the library from the older UIKit/Object-C implementation to Swift and SwiftUI.
- Replaced delegate-driven editing events with closure callbacks: `onBeginEditing` and `onEndEditing`.
- Added a SwiftUI example app with `CAAutoFillTextFieldApp` and `ContentView`.
- Removed the legacy Objective-C example app entry points and storyboard-driven setup.
- Raised the iOS deployment target to iOS 15.
- Added Swift Package Manager support with a root `Package.swift`.
- Cleaned up the example project so it builds correctly with the current SwiftUI sample.

## Requirements

- iOS 15.0+
- Swift 5.0+

## Example

The example app lives under `Example/CAAutoFillTextField` and demonstrates the SwiftUI-based API.

To run the CocoaPods example project:

```bash
cd Example
pod install
open CAAutoFillTextField.xcworkspace
```

## Installation

CAAutoFillTextField is available through [CocoaPods](https://cocoapods.org). To install
it, simply add the following line to your Podfile:

```ruby
pod 'CAAutoFillTextField'
```

### Swift Package Manager

Add `https://github.com/chandanankush/CAAutoFillTextField.git` as a package dependency in Xcode, then add the `CAAutoFillTextField` product to your target.

## Usage

```swift
import SwiftUI
import CAAutoFillTextField

struct DemoView: View {
    @State private var city = ""

    private let cities = [
        CAAutoCompleteObject(objName: "New York", objID: 1),
        CAAutoCompleteObject(objName: "London", objID: 2),
        CAAutoCompleteObject(objName: "Tokyo", objID: 3)
    ]

    var body: some View {
        CAAutoFillTextField(
            text: $city,
            dataSource: cities,
            onBeginEditing: {
                print("Started editing")
            },
            onEndEditing: {
                print("Finished editing")
            }
        )
    }
}
```

## API

- `CAAutoCompleteObject`: Identifiable suggestion model with `objName`, `objID`, `isSelectable`, and `isDefaultSelected`.
- `CAAutoFillTextField`: SwiftUI view that accepts a bound `text` value and a `[CAAutoCompleteObject]` data source.
- `canEdit`: Enables or disables editing.
- `onBeginEditing`: Called when the text field receives focus.
- `onEndEditing`: Called when the text field loses focus.

## Author

chandanankush, chandan.ankush@gmail.com

## License

CAAutoFillTextField is available under the MIT license. See the LICENSE file for more info.
