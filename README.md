# CEHV_DS

**The Agent-Native, White-Label Design System for Apple Ecosystems.**  
Engineered in Swift 6 for iOS 18+, macOS 15+, and visionOS 1+.

[![Swift](https://img.shields.io/badge/Swift-6.0-orange.svg?style=flat)](https://swift.org)
[![Platform](https://img.shields.io/badge/Platform-iOS%20%7C%20macOS%20%7C%20visionOS-blue.svg?style=flat)](https://developer.apple.com)
[![License](https://img.shields.io/badge/License-MIT-green.svg?style=flat)](LICENSE)

---

## Highlights

- ⚡️ **60+ Production-Ready Components:** Atoms, Molecules, Organisms, and Spatial Containers (Buttons, TextFields, Sliders, OTP inputs, Bento Grids, Bottom Sheets, and more).
- 🎨 **White-Label by Design:** Invert or inject entire brand palettes in 5 lines of code. Single-hex `ColorRamp` builders automatically handle WCAG contrast and lightness normalization.
- 🔒 **Zero Source Bloat & Closed-Source Security:** Distributed as an optimized, multi-slice `.xcframework` binary. Instant link times and zero compilation overhead for client apps.
- 🤖 **Agent-Native Architecture:** Ships with `.cursorrules` and `cehv_manifest.json`—allowing Cursor, Claude Code, Copilot, and Antigravity to build compliant screens with zero hallucinations.
- 📐 **Figma Parity:** Matching Figma Variables with Multi-Mode support and Figma Code Connect templates.

---

## Installation via Swift Package Manager

### Xcode Interface
1. Open your project in Xcode.
2. Navigate to **File > Add Package Dependencies...**
3. Enter the repository URL:
   ```text
   https://github.com/charlieherbozo/CEHV_DS.git
   ```
4. Select **Exact Version** or **Up to Next Major** and add `CEHV_DS` to your app target.

### In `Package.swift`
```swift
dependencies: [
    .package(url: "https://github.com/charlieherbozo/CEHV_DS.git", from: "1.0.0")
],
targets: [
    .target(
        name: "MyApp",
        dependencies: [
            .product(name: "CEHV_DS", package: "CEHV_DS")
        ]
    )
]
```

---

## 60-Second Quickstart

### 1. Define Your Brand
Create your brand theme using turnkey single-hex color ramps:

```swift
import SwiftUI
import CEHV_DS

let myBrand = DSBrand(
    id: "acme_fintech",
    name: "Acme FinTech",
    primary: ColorRamp(hex: "#0055FF"),      // Primary button & active states
    secondary: ColorRamp(hex: "#0F172A"),    // Contrast containers
    tintedNeutral: ColorRamp(hex: "#F8FAFC"),// Subdued surfaces & borders
    accent: ColorRamp(hex: "#10B981"),       // Badges & highlights
    tertiary: ColorRamp(hex: "#6366F1")
)
```

### 2. Inject It at the App Root
```swift
@main
struct MyApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .brandTheme(myBrand) // Injects tokens across all components!
        }
    }
}
```

### 3. Build UI with Pre-Built Components
```swift
struct ContentView: View {
    @State private var email = ""
    @State private var isAgreed = false
    
    var body: some View {
        VStack(spacing: 20) {
            DSPageHeader("Get Started", subtitle: "Enter your account credentials")
            
            DSCard {
                VStack(spacing: 16) {
                    DSTextField("Email Address", text: $email, leadingIcon: "envelope")
                    DSCheckBox("I agree to the terms", isOn: $isAgreed)
                }
            }
            
            DSButton("Continue", variant: .brand) {
                // Perform action
            }
        }
        .padding()
    }
}
```

---

## 🤖 AI Agent Integration (Cursor, Claude Code, Copilot)

CEHV_DS is the first design system designed natively for AI-driven development.

1. Copy `.cursorrules` to the root of your project.
2. Ensure `Agent/cehv_manifest.json` is included in your workspace.
3. Prompt your agent:
   > *"Build a checkout review screen using CEHV_DS."*

Your AI assistant will immediately write 100% token-compliant, accessibility-checked code using `CEHV_DS` components without using raw SwiftUI primitives.

---

## 📐 Figma Suite & Code Connect

- **Figma Variables:** Import `Figma/Tokens/FigmaVariablesExport.json` into Figma to get token parity with multi-mode brand switching.
- **Code Connect:** Check `Figma/CodeConnect/` to map Figma components directly to production Swift code in Dev Mode.

---

## License

CEHV_DS is released under the [MIT License](LICENSE).
