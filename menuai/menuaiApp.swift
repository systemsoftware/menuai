import SwiftUI

@main
struct NodeDriveFSApp: App {
    
    init() {
        NotificationCenter.default.addObserver(
            forName: NSApplication.didFinishLaunchingNotification,
            object: nil,
            queue: .main
        ) { _ in
            NSApp.setActivationPolicy(.accessory)
        }
    }
    
    var body: some Scene {

        MenuBarExtra("MenuAI", systemImage: "sparkles.2") {
            MenuBarView()
        }

        Window("MenuAI", id: "win") {
            ContentView()
        }
        .defaultSize(width: 800, height: 550)
        
        Window("MenuAI Settings", id:"settings"){
            SettingsView()
        }
        .defaultSize(width: 500, height: 300)
        
    }
}

struct MenuBarView: View {
    @Environment(\.openWindow) private var openWindow

    var body: some View {
        Button("Open") {
            openWindow(id: "win")
            NSApp.activate(ignoringOtherApps: true)
        }
        Divider()
        Button("Settings") {
            openWindow(id:"settings")
            NSApp.activate(ignoringOtherApps: true)
        }
        Divider()
        Button("Quit") {
            NSApplication.shared.terminate(nil)
        }
    }
}
