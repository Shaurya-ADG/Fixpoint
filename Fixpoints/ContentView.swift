
import SwiftUI

struct BubbleBackground: View {
    @State private var bubbles: [Bubble] = []
    
    struct Bubble: Identifiable {
        let id = UUID()
        let size: CGFloat
        let x: CGFloat
        let y: CGFloat
        let speed: Double
    }
    
    init() {
        // Create random bubbles
        for _ in 0..<15 {
            bubbles.append(Bubble(
                size: CGFloat.random(in: 20...80),
                x: CGFloat.random(in: 0...1),
                y: CGFloat.random(in: 0...1),
                speed: Double.random(in: 5...15)
            ))
        }
    }
    
    var body: some View {
        ZStack {
            ForEach(bubbles) { bubble in
                Circle()
                    .fill(Color.white.opacity(0.1))
                    .frame(width: bubble.size, height: bubble.size)
                    .position(
                        x: UIScreen.main.bounds.width * bubble.x,
                        y: UIScreen.main.bounds.height * bubble.y
                    )
                    .modifier(BubbleMoveModifier(speed: bubble.speed))
            }
        }
    }
}

struct BubbleMoveModifier: ViewModifier {
    @State private var move = false
    let speed: Double
    
    func body(content: Content) -> some View {
        content
            .offset(y: move ? -UIScreen.main.bounds.height : 0)
            .animation(
                Animation.linear(duration: speed)
                    .repeatForever(autoreverses: false),
                value: move
            )
            .onAppear {
                move = true
            }
    }
}

// MARK: - MainTabView.swift
import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {
            ComplaintFormView()
                .tabItem {
                    Label("Report", systemImage: "plus.bubble.fill")
                }
            
            ComplaintHistoryView()
                .tabItem {
                    Label("History", systemImage: "clock.fill")
                }
            
            
            
            SettingsView()
                .tabItem {
                    Label("Settings", systemImage: "gearshape.fill")
                }
        }
        .accentColor(.blue)
    }
}


#Preview {
    MainTabView()
        .environmentObject(ThemeManager())
        .environmentObject(ComplaintViewModel())
        .environmentObject(UserSettings())
}











