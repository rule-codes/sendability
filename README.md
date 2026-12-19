# sendability

Use this package to carry a value that is not Sendable across a concurrency boundary, through an explicit, greppable assertion of sendability made where the value is wrapped.

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/sendability", branch: "main")`
- `.product(name: "Sendability", package: "sendability")`
- `.product(name: "Sendability Test Support", package: "sendability")`

## Products

- `Sendability` (library)
- `Sendability Test Support` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Sendability

- `Sendability` (enum)
- `Sendability.Unchecked` (struct)

### Sendability_Test_Support

- `Sendability.Laws` (enum)

## Laws

- `Sendability.Laws.equality(_:to:)`
- `Sendability.Laws.identity(_:observe:)`
- `Sendability.Laws.transfer(_:observe:)`
