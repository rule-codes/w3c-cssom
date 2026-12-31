# w3c-cssom

An independent implementation of W3C CSSOM. Not affiliated with, endorsed by or certified by the W3C.

Use this package when you build CSS text by hand and need identifiers, strings and URLs serialized the way the CSSOM specifies, so that any value is safe to put in a stylesheet.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

Only this package's own tests cover it: no public test program and no public test data does.

## Install

- `.package(url: "https://github.com/rule-codes/w3c-cssom", branch: "main")`
- `.product(name: "W3C CSSOM", package: "w3c-cssom")`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `W3C CSSOM` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### W3C_CSSOM

- `W3C.CSSOM` (enum)
- `W3C.CSSOM.CustomIdent` (struct)
- `W3C.CSSOM.DashedIdent` (struct)
- `W3C.CSSOM.Ident` (struct)
- `W3C.CSSOM.Local` (struct)
- `W3C.CSSOM.String` (struct)
- `W3C.CSSOM.Url` (struct)
