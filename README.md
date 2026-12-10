# exponential

Use this package when generic code needs exponentials or logarithms of a floating-point scalar without picking a math library: constrain on Exponential.Protocol and let the conforming type supply the backend.

Class: atom.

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

## Laws

- `Exponential.Laws.domain(_:)`
- `Exponential.Laws.exact(_:within:)`
- `Exponential.Laws.limits(_:)`
- `Exponential.Laws.nan(_:)`
- `Exponential.Laws.tiny(_:)`
- `Exponential.Laws.zero(_:)`
