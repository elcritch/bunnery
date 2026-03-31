# bunnery

Helpers for Nim JS builds with Bun bundling/tree-shaking.

## Install

Use Atlas for dependencies:

```bash
atlas install
```

## Preferred API (build module)

Import build procs directly:

```nim
import bunnery/build
```

Preferred high-level procs:
- `buildNimAndBundleJs` for Nim source -> Nim JS -> Bun bundle
- `combinePrebuiltNimJs` for prebuilt Nim JS + app JS -> Bun bundle

Example:

```nim
import bunnery/build

let cmds = buildNimAndBundleJs(
  nimEntry = "src/main.nim",
  run = false
)
echo cmds.nimCmd
echo cmds.bundleCmd
```

### Optional outputs and defaults

- `nimJsOut = ""` means Nim uses its default JS output location (`<nimEntry>.js`).
- `bundleOut = ""` means Bunnery writes to `<entry>.bundle.js`.
  - For `buildNimAndBundleJs`, this is based on resolved `nimJsOut`.
  - For `combinePrebuiltNimJs`, this is based on `prebuiltNimJs`.

## Tasks module (imported separately)

Task definitions are in `bunnery/tasks` and should be included from NimScript files (`config.nims` or `.nimble`):

```nim
include bunnery/tasks
```

This adds:
- `bunBuild`
- `bunCombine`

Env vars supported by tasks:
- `BUNNERY_NIM_ENTRY`
- `BUNNERY_NIM_JS_OUT`
- `BUNNERY_BUNDLE_OUT`
- `BUNNERY_NIM_FLAGS`
- `BUNNERY_BUN_FLAGS`
- `BUNNERY_PREBUILT_NIM_JS`
- `BUNNERY_APP_JS_ENTRY`

## Include helper sample

Runnable NimScript sample:

```bash
nim e --path:src tests/samples/include_bunnery.nims
```

