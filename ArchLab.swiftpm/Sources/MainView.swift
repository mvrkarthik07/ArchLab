import SwiftUI

struct MainView: View {
    @StateObject var engine = ArchEngine()
    
    var body: some View {
        VStack(spacing: 0) {
            // Pro-Level HUD
            MetricsHUD(engine: engine)
            
            ZStack {
                Color.black.ignoresSafeArea()
                
                // Connection Pathing (The "Wireframe")
                Canvas { context, size in
                    let path = Path { p in
                        for i in 0..<engine.nodes.count - 1 {
                            p.move(to: engine.nodes[i].position)
                            p.addLine(to: engine.nodes[i+1].position)
                        }
                    }
                    context.stroke(path, with: .color(engine.errorRate > 10 ? .red.opacity(0.3) : .cyan.opacity(0.2)), lineWidth: 2)
                }
                
                // Interactive Nodes
                ForEach($engine.nodes) { $node in
                    NodeView(node: node, isFailing: engine.errorRate > 15)
                        .position(node.position)
                        .gesture(DragGesture().onChanged { node.position = $0.location })
                }
            }
            .overlay(SystemAlertOverlay(errorRate: engine.errorRate))
            
            // Infrastructure Controls
            ControlPanel(engine: engine)
        }
    }
}

// Sub-component for Node Visuals
struct NodeView: View {
    let node: SystemNode
    let isFailing: Bool
    
    var body: some View {
        VStack(spacing: 8) {
            ZStack {
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color(white: 0.15))
                    .frame(width: 60, height: 60)
                    .overlay(RoundedRectangle(cornerRadius: 16).stroke(isFailing ? Color.red : Color.cyan.opacity(0.6), lineWidth: 2))
                    .shadow(color: isFailing ? .red.opacity(0.5) : .clear, radius: 10)
                
                Image(systemName: node.type.rawValue)
                    .font(.title2)
                    .foregroundColor(isFailing ? .red : .white)
            }
            Text(node.type.name)
                .font(.system(size: 10, weight: .bold, design: .monospaced))
                .foregroundColor(.secondary)
        }
    }
}

struct SystemAlertOverlay: View {
    let errorRate: Double
    var body: some View {
        if errorRate > 20 {
            Rectangle()
                .stroke(Color.red, lineWidth: 4)
                .opacity(0.3)
                .ignoresSafeArea()
                .transition(.opacity)
        }
    }
}