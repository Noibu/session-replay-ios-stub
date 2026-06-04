# NoibuSessionReplayStub

A zero-dependency drop-in stub for `NoibuSessionReplay`, intended for Xcode Preview and simulator builds.

Linking the real `NoibuSessionReplay` SDK in simulator targets pulls in the full Datadog suite (DatadogCore, DatadogRUM, DatadogSessionReplay) plus the KMP XCFramework. This causes Xcode Previews to time out on launch. This stub replaces the real SDK in those builds — same public API, all methods are no-ops, no external dependencies.

---

## One-Time Setup

### 1. Add both packages to your Xcode project

- **Real SDK**: `https://github.com/Noibu/session-replay-ios.git` (exact version)
- **Stub**: `https://github.com/Noibu/session-replay-ios-stub.git`

Do not add either product to any target during this step.

### 2. Duplicate your app target

Select your app target → right-click → **Duplicate**. Rename it to `MyApp (Preview)`.

> **Xcode 16 note:** After duplicating, open `project.pbxproj` and find the `PBXFileSystemSynchronizedBuildFileExceptionSet` entry for the new target. Clear its `membershipExceptions` list so all source files are compiled:
> ```
> membershipExceptions = (
> );
> ```

### 3. Link the correct framework to each target

- **Original target** → General → Frameworks → add `NoibuSessionReplay`
- **Preview target** → General → Frameworks → add `NoibuSessionReplayStub`

Each target should link exactly one.

### 4. Add a bridging file to both targets

Create `NoibuSDK.swift` and add it to **both** targets:

```swift
#if NOIBU_STUB
@_exported import NoibuSessionReplayStub
#else
@_exported import NoibuSessionReplay
#endif
```

### 5. Remove explicit imports from all other files

Delete `import NoibuSessionReplay` from every file in your project. The `@_exported` in `NoibuSDK.swift` makes the module available everywhere without an explicit import. Leaving the import in other files will cause a compile error in the Preview target where `NoibuSessionReplay` is not linked.

### 6. Add the compilation flag to the Preview target

**Preview target** → Build Settings → `SWIFT_ACTIVE_COMPILATION_CONDITIONS` → Debug row.

Set the value to `DEBUG NOIBU_STUB` (space-separated). Do not use the `[arch=*]` override — it replaces rather than appends the existing value.

### 7. Rename the Preview scheme

Product → Scheme → Manage Schemes → rename the auto-generated scheme to `MyApp (Preview)`.

---

## Daily Usage

| Goal | Scheme |
|------|--------|
| Xcode Previews | `MyApp (Preview)` |
| Device testing | `MyApp` |

Switch schemes in the Xcode toolbar. No other changes needed.

---

## API Coverage

All public SDK types are stubbed with no-op implementations:

| Type | Methods |
|------|---------|
| `Noibu` | `initialize`, `didNavigate`, `addCustomAttribute`, `addError` (×3), `isInitialized` |
| `NoibuConfig` | Full initializer with all parameters |
| `NoibuPrivacyMode` | `.maskAll`, `.maskSensitive`, `.allowAll` |
| `NoibuWebViewTracking` | `enable(_:)`, `disable(_:)` |
| `View` extensions | `.trackView(name:)`, `.trackTapAction(name:)` |

Call sites require no changes between the real SDK and the stub.
