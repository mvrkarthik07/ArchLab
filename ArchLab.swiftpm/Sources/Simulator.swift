import SwiftUI

class ArchEngine: ObservableObject {
    @Published var nodes: [SystemNode] = [
        SystemNode(type: .client, position: CGPoint(x: 100, y: 300)),
        SystemNode(type: .api, position: CGPoint(x: 300, y: 300)),
        SystemNode(type: .database, position: CGPoint(x: 500, y: 300))
    ]
    
    @Published var activeScenario: Scenario = Scenario.list[0]
    
    // Logic: Latency = sum(node_latency) * scenario_multiplier
    // If Cache exists, reduce Latency. If Queue exists, reduce Error Rate.
    var latency: Double {
        let hasCache = nodes.contains { $0.type == .cache }
        let base = nodes.reduce(0) { $0 + $1.type.baseLatency }
        let reduction = hasCache ? 0.6 : 1.0
        return base * activeScenario.multiplier * reduction
    }
    
    var errorRate: Double {
        let hasQueue = nodes.contains { $0.type == .queue }
        if activeScenario.multiplier > 4.0 && !hasQueue { return 12.5 }
        return 0.2
    }
    
    var cost: Int { nodes.count * 120 }
    
    func addNode(_ type: NodeType) {
        let newNode = SystemNode(type: type, position: CGPoint(x: 400, y: 150))
        nodes.append(newNode)
    }
}