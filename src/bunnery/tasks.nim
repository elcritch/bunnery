import ./build

proc envOrDefault(name: string, defaultValue: string): string =
  result = getEnv(name)
  if result.len == 0:
    result = defaultValue

task bunBuild, "Build Nim JS and bundle it with Bun":
  let nimEntry = envOrDefault("BUNNERY_NIM_ENTRY", "src/main.nim")
  let nimJsOut = getEnv("BUNNERY_NIM_JS_OUT")
  let bundleOut = getEnv("BUNNERY_BUNDLE_OUT")
  let nimFlags = getEnv("BUNNERY_NIM_FLAGS")
  let bunFlags = getEnv("BUNNERY_BUN_FLAGS")
  let resolvedNimJsOut =
    if nimJsOut.strip().len > 0:
      nimJsOut
    else:
      defaultNimJsOut(nimEntry)
  let resolvedBundleOut =
    if bundleOut.strip().len > 0:
      bundleOut
    else:
      defaultBundleOut(resolvedNimJsOut)
  discard buildNimAndBundleJs(nimEntry, nimJsOut, bundleOut, nimFlags, bunFlags)
  echo "bunBuild output: " & resolvedBundleOut

task bunCombine, "Bundle a prebuilt Nim JS output with additional JS":
  let prebuiltNimJs = envOrDefault("BUNNERY_PREBUILT_NIM_JS", "build/app.nim.js")
  let appJsEntry = envOrDefault("BUNNERY_APP_JS_ENTRY", "src/app.js")
  let bundleOut = getEnv("BUNNERY_BUNDLE_OUT")
  let bunFlags = getEnv("BUNNERY_BUN_FLAGS")
  let resolvedBundleOut =
    if bundleOut.strip().len > 0:
      bundleOut
    else:
      defaultBundleOut(prebuiltNimJs)
  discard combinePrebuiltNimJs(prebuiltNimJs, appJsEntry, bundleOut, bunFlags)
  echo "bunCombine output: " & resolvedBundleOut
