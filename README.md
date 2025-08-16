# SwiftGStreamer

A tiny Swift package that exposes a thin, Swifty entrypoint to the GStreamer C API. It uses a SwiftPM system library target (`CGStreamer`) to link against your platform's GStreamer installation, and a small Swift wrapper (`GstWrapper`) to initialize GStreamer and read its version string.

## Features
- SwiftPM package (Swift Tools 6.2)
- Links to GStreamer via `pkg-config`
- Works on macOS and Linux (with GStreamer installed)

## Requirements
- Swift 6.2+
- `pkg-config`
- GStreamer 1.0 development files
  - Base plugins are recommended for typical use

## Install GStreamer

### macOS (Homebrew)
```bash
brew update
brew install pkg-config gstreamer gst-plugins-base
```

### Ubuntu/Debian (APT)
```bash
sudo apt update
sudo apt install -y pkg-config libgstreamer1.0-dev libgstreamer-plugins-base1.0-dev
```

## Building this package
```bash
# from the repository root
swift build
# optionally run in Xcode: open Package.swift in Xcode 16+
```

If build fails with a header-not-found error for `gst/gst.h`, see "Header path notes" below.

## Using from another SwiftPM project
Add this package as a dependency in your `Package.swift`:

```swift
// inside Package.swift
.dependencies = [
    // Replace the URL with your repository URL (HTTPS or SSH)
    .package(url: "https://github.com/<you>/SwiftGStreamer.git", branch: "master")
]

// in your target
.target(
    name: "YourAppOrLib",
    dependencies: [
        .product(name: "SwiftGStreamer", package: "SwiftGStreamer")
    ]
)
```

> Tip: Prefer a version tag (e.g. `from: "0.1.0"`) once you create releases; `branch:` is fine while iterating.

## Quick start (code)
```swift
import SwiftGStreamer

let gst = GstWrapper() // calls gst_init(nil, nil)
print("GStreamer version: \(gst.version())")
```

## Header path notes (module.modulemap)
This package defines a system module in `Sources/CGStreamer/module.modulemap`. It currently points to the Homebrew Apple Silicon default include path:

- `/opt/homebrew/include/gstreamer-1.0/gst/gst.h`

If your GStreamer headers live elsewhere, you have two options:

1) Update the path in `Sources/CGStreamer/module.modulemap` to match your system, for example on Intel macOS:
- `/usr/local/include/gstreamer-1.0/gst/gst.h`

2) Make the header generic and rely on `pkg-config` include flags added by SwiftPM. Change the `header` line to:
```
header "gst/gst.h"
```
SwiftPM will use `pkg-config gstreamer-1.0` (configured in `Package.swift`) to supply the appropriate include directories.

If you see linker errors about `gstreamer-1.0`, ensure the GStreamer libraries are installed and discoverable by your linker. On macOS, Homebrew typically sets up `rpath` so this works out of the box. On Linux, the development packages above are sufficient for most distros.

## Troubleshooting
- "gst/gst.h file not found":
  - Ensure GStreamer dev headers are installed
  - Adjust `module.modulemap` header path, or switch to `header "gst/gst.h"`
  - Confirm `pkg-config --cflags gstreamer-1.0` prints include paths
- "pkg-config not found": install `pkg-config` (see install section)
- Linker cannot find `gstreamer-1.0`: confirm GStreamer libs are installed (`brew info gstreamer` or `apt show libgstreamer1.0-dev`)

## Project layout
- `Package.swift`: SwiftPM manifest; declares the Swift target and the `CGStreamer` system library target
- `Sources/CGStreamer/module.modulemap`: system module definition for GStreamer
- `Sources/SwiftGStreamer/SwiftGStreamer.swift`: minimal wrapper (`GstWrapper`) that initializes GStreamer and exposes a `version()` helper

## License
No license specified yet. Consider adding one (e.g., MIT) to clarify usage rights.
