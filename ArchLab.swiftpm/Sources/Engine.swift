import SwiftUI

class ArchEngine: ObservableObject {
    @Published var nodes: [SystemNode] = [
        SystemNode(type: .client, position: CGPoint(x: 100, y: 350)),
        SystemNode(type: .api, position: CGPoint(x: 350, y: 350)),
        SystemNode(type: .database, position: CGPoint(x: 600, y: 350))
    ]
    @Published var activeScenario = Scenario.defaults[0]
    
    // Performance Metrics (Calculated Properties)
    var latency: Double {
        let hasCache = nodes.contains { $0.type == .cache }
        let hasCDN = nodes.contains { $0.type == .cdn }
        
        var val = 120.0 * activeScenario.latencyMultiplier
        val *= hasCache ? 0.25 : 1.0 // 75% Latency reduction for Redis
        val *= hasCDN ? 0.65 : 1.0   // 35% Latency reduction for CDN
        
        // Jitter: Higher load increases P99 latency tail
        return val + (activeScenario.loadFactor * 5.0)
    }
    
    var errorRate: Double {
        let hasQueue = nodes.contains { $0.type == .queue }
        let load = activeScenario.loadFactor
        
        // Failure Logic: Systems without queues fail exponentially under 4x load
        if load > 4.0 && !hasQueue {
            return min(99.9, pow(load, 2) * 2.5)
        }
        return 0.1
    }
    
    var monthlyCost: Int {
        let baseCost = nodes.count * 450
        let trafficCost = Int(activeScenario.loadFactor * 250)
        return baseCost + trafficCost
    }

    func addNode(_ type: NodeType) {
        withAnimation(.spring()) {
            nodes.append(SystemNode(type: type, position: CGPoint(x: 450, y: 200)))
        }
    }
}