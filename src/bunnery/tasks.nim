import ./build

proc envOrDefault(name: string, defaultValue: string): string =
  result = getEnv(name)
  if result.len == 0:
    result = defaultValue

task bunBuild, "Build Nim JS and bundle it with Bun":
  let nimEntry = envOrDefault("BUNNERY_NIM_ENTRY", "src/main.nim")
  let nimJsOut = envOrDefault("BUNNERY_NIM_JS_OUT", "build/app.nim.js")
  let bundleOut = envOrDefault("BUNNERY_BUNDLE_OUT", "dist/app.js")
  let nimFlags = getEnv("BUNNERY_NIM_FLAGS")
  let bunFlags = getEnv("BUNNERY_BUN_FLAGS")
  discard buildNimAndBundle(nimEntry, nimJsOut, bundleOut, nimFlags, bunFlags)
  echo "bunneryBuild output: " & bundleOut

task bunCombine, "Bundle a prebuilt Nim JS output with additional JS":
  let prebuiltNimJs = envOrDefault("BUNNERY_PREBUILT_NIM_JS", "build/app.nim.js")
  let appJsEntry = envOrDefault("BUNNERY_APP_JS_ENTRY", "src/app.js")
  let bundleOut = envOrDefault("BUNNERY_BUNDLE_OUT", "dist/app.js")
  let bunFlags = getEnv("BUNNERY_BUN_FLAGS")
  discard combinePrebuiltNimJs(prebuiltNimJs, appJsEntry, bundleOut, bunFlags)
  echo "bunneryCombine output: " & bundleOut
