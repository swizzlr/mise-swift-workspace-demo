# Swift monorepo demo

Two independent Swift products, `FooApp` and `BarApp`, with app-specific feature
packages and shared local libraries. The app products are deliberately small
libraries rather than iOS applications, so everything runs through the Swift CLI
without Xcode projects, signing, simulators, or remote dependencies.

Each of the **9 packages** contains one public type and one XCTest test.

This is a demo for a proposed mise feature, not a feature available in released
mise. The companion implementation is prepared on
[`swizzlr/mise`, branch `feat/swift-workspace-provider`](https://github.com/swizzlr/mise/tree/feat/swift-workspace-provider).
Build that branch using mise's
[contribution guide](https://mise.jdx.dev/contributing.html), with Swift 6.0 or newer
on `PATH` to run this demo. Keep the mise and demo checkouts as siblings, or set
`MISE_BIN` to the built binary explicitly.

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

There is no umbrella `Package.swift`: each app owns its product and dependencies.
Both app roots are entry points in `[monorepo].swift_roots`. Mise follows local
package paths recursively and deduplicates shared packages. `config_roots`
separately identifies the directories containing explicit mise tasks.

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

## Inspect the graph

Run these commands from this directory. Set `MISE_BIN` to a binary containing the
Swift workspace provider; the default assumes a sibling `mise` source checkout.

```sh
export MISE_BIN="${MISE_BIN:-../mise/target/debug/mise}"
export MISE_AUTO_INSTALL=0
export MISE_TRUSTED_CONFIG_PATHS="$PWD"

"$MISE_BIN" tasks graph
"$MISE_BIN" tasks graph --explain
"$MISE_BIN" tasks graph --json
```

## Run tests through mise

Each package explicitly defines a `test` task. Scratch artifacts stay outside the
source tree, under `/tmp/mise-swift-workspace-demo/<PackageName>`.

```sh
# Every package's test suite
"$MISE_BIN" run --jobs 2 //...:test

# Each independent app product
"$MISE_BIN" run //FooApp:test
"$MISE_BIN" run //BarApp:test

# App-specific features and shared libraries
"$MISE_BIN" run //FooApp/FooFeature:test
"$MISE_BIN" run //BarApp/BarFeature:test
"$MISE_BIN" run //SharedPackages/Core:test -- --filter CoreTests
```

The Swift provider can also suggest `swift test` tasks for packages with test
targets. Enable them with `[settings] task.auto_infer = ["swift"]`. Explicit tasks
in this demo replace those suggestions, preserving their scratch-path commands.
Graph discovery itself does not execute tests.

## Affected tasks

`--affected` requires Git history. After cloning this repository, a tracked
working-tree edit is enough to demonstrate selection without running tests:

```sh
printf '\n// affected-task demo\n' >> FooApp/FooFeature/Sources/FooFeature.swift
"$MISE_BIN" run --affected --affected-uncommitted --affected-explain --dry-run test
```

That edit selects `FooFeature` and `FooApp`, not `BarApp` or shared packages.
Use `--affected-json` to inspect the selection as JSON. For a committed CI range:

```sh
"$MISE_BIN" run --affected --affected-base origin/main --affected-head HEAD test
```

Mise uses package roots and transitive dependents to select tasks. It does not
select individual test targets within a package.

## License

MIT; see [LICENSE](LICENSE).

*AI-assisted — Tool: Pi; model: toast/global.openai.gpt-6.1-sol; version: 1.5.2.*
