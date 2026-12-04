# Swift monorepo demo

Two independent Swift products, `FooApp` and `BarApp`, with app-specific feature
packages and shared local libraries. The app products are deliberately small
libraries rather than iOS applications, so everything runs through the Swift CLI
without Xcode projects, signing, simulators, or remote dependencies.

Each of the **9 packages** contains one public type and one XCTest test.

## Layout

```text
.
├── mise.toml
├── FooApp/
│   ├── Package.swift          # FooApp product
│   ├── Sources/
│   ├── Tests/
│   ├── mise.toml
│   └── FooFeature/            # Only FooApp consumes this feature
├── BarApp/
│   ├── Package.swift          # BarApp product
│   ├── Sources/
│   ├── Tests/
│   ├── mise.toml
│   └── BarFeature/            # Only BarApp consumes this feature
└── SharedPackages/
    ├── Base/
    ├── Core/
    ├── Logging/
    ├── Networking/
    └── Analytics/
```

There is no umbrella `Package.swift`: each app owns its product and declares
local dependencies by path. Shared packages live outside both app directories.

## Dependency graph

Arrows point from a consumer to its dependencies: **9 projects, 15 edges**.

```mermaid
graph TD
  FooApp --> FooFeature
  FooApp --> Core
  BarApp --> BarFeature
  BarApp --> Core
  FooFeature --> Core
  FooFeature --> Networking
  FooFeature --> Analytics
  BarFeature --> Core
  BarFeature --> Analytics
  Networking --> Core
  Networking --> Logging
  Analytics --> Core
  Analytics --> Logging
  Core --> Base
  Logging --> Base
```

This graph makes app boundaries visible:

- Changes to `FooApp/FooFeature` affect `FooFeature` and `FooApp`, not `BarApp`.
- Changes to `BarApp/BarFeature` affect `BarFeature` and `BarApp`, not `FooApp`.
- Changes to `SharedPackages/Analytics` affect both features and both app products.
- Changes to `SharedPackages/Networking` affect `Networking`, `FooFeature`, and
  `FooApp`, but not `BarApp`.

## License

MIT; see [LICENSE](LICENSE).

*AI-assisted — Tool: Pi; model: toast/global.openai.gpt-6.1-sol; version: 1.5.2.*
