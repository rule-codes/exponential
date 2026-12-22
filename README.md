# exponential

Use this package when generic code needs exponentials or logarithms of a floating-point scalar without picking a math library: constrain on Exponential.Protocol and let the conforming type supply the backend.

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/exponential", branch: "main")`
- `.product(name: "Exponential", package: "exponential")`
- `.product(name: "Exponential Test Support", package: "exponential")`

## Products

- `Exponential` (library)
- `Exponential Test Support` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Exponential

- `Exponential` (enum)
- `Exponential.Protocol` (protocol)

### Exponential_Test_Support

- `Exponential.Laws` (enum)

## Laws

- `Exponential.Laws.domain(_:)`
- `Exponential.Laws.exact(_:within:)`
- `Exponential.Laws.limits(_:)`
- `Exponential.Laws.nan(_:)`
- `Exponential.Laws.tiny(_:)`
- `Exponential.Laws.zero(_:)`
