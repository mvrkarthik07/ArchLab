# ArchLab: Distributed Systems Simulator

ArchLab is a high-fidelity architectural playground built to visualize the brutal tradeoffs between **Latency**, **Reliability**, and **Cost**. Instead of a static demo, it simulates how infrastructure reacts to real-world pressure through a dynamic logic engine.

## 🏛️ Core Thesis
Software architecture is the art of managing tradeoffs. ArchLab moves beyond simple diagrams by providing a "Build-Break-Fix" loop. Users experience firsthand how adding a **Redis Cache** or a **Message Queue** physically changes system behavior under load, demonstrating engineering intuition over basic UI implementation.

## 🛠️ Technical Implementation
* **Reactive State Engine**: Built on a decoupled `@Published` architecture, the simulation uses non-linear failure logic to mimic real-world cascading failures.
* **The "Queue" Buffer**: Implements logic gates where traffic spikes result in exponential 5xx errors unless an asynchronous buffer is present, demonstrating an understanding of system saturation points.
* **Performance Visualization**: Leverages the **SwiftUI Canvas API** for 60fps path rendering, providing visceral, color-coded feedback as system health degrades.
* **Offline First**: Zero external dependencies. Uses native SF Symbols and CoreGraphics to ensure 100% reliability and performance on-device without network overhead.

## 🚀 The Simulation Loop
1. **Observe**: Monitor baseline metrics (Latency, Error Rate, Cost) of a standard Client-API-DB stack.
2. **Stress**: Trigger a **"Viral Spike"** scenario to observe database congestion and exponential error growth.
3. **Architect**: Introduce infrastructure components like a **Redis Cache** to drop latency or a **Message Queue** to stabilize ingress.
4. **Optimize**: Refine the architecture to balance the monthly financial burn against performance requirements.

## 📂 Project Structure
* `Package.swift`: Swift Package Manager configuration for an iOS Application target.
* `Sources/App.swift`: Main entry point and lifecycle management.
* `Sources/MainView.swift`: Consolidated reactive UI, including the HUD and Interactive Canvas.
* `Sources/Engine.swift`: The simulation "Brain" containing tradeoff math and state logic.
* `Sources/Models.swift`: Immutable data structures for System Nodes and Scenarios.

---

### **Submission Checklist**
* The root folder is named `ArchLab.swiftpm`.
* `Package.swift` is located in the root directory.
* The `Sources/` folder contains only the four primary `.swift` files to ensure module scope clarity.