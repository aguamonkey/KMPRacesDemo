import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            RacesSwiftUIView()
                .tabItem {
                    Label("SwiftUI", systemImage: "swift")
                }

            RacesUIKitContainer()
                .tabItem {
                    Label("UIKit", systemImage: "square.grid.2x2")
                }
        }
    }
}
