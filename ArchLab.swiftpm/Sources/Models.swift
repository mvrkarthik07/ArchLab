import SwiftUI

enum NodeType: String, CaseIterable, Identifiable {
    case client = "iphone"
    case api = "square.stack.3d.up"
    case cache = "bolt.horizontal.fill"
    case database = "externaldrive.fill"
    case queue = "tray.2.fill"
    
    var id: String { self.rawValue }
    var displayName: String { self.rawValue.uppercased() }
    
    var baseLatency: Double {
        switch self { case .cache: return 5; case .database: return 120; default: return 20 }
    }
}

struct SystemNode: Identifiable {
    let id = UUID()
    var type: NodeType
    var position: CGPoint
    var isOverloaded: Bool = false
}

struct Scenario: Identifiable {
    let id = UUID()
    let name: String
    let description: String
    let multiplier: Double
    let icon: String
}

extension Scenario {
    static let list = [
        Scenario(name: "Normal Traffic", description: "Steady flow.", multiplier: 1.0, icon: "checkmark.circle"),
        Scenario(name: "Traffic Spike", description: "10x request volume.", multiplier: 4.5, icon: "bolt.shade.fill"),
        Scenario(name: "DB Latency", description: "Database is struggling.", multiplier: 8.0, icon: "exclamationmark.triangle")
    ]
}