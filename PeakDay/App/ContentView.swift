import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            SessionInputView()
                .tabItem {
                    Label("Session", systemImage: "waveform.path.ecg")
                }

            SubstanceListView()
                .tabItem {
                    Label("Browse", systemImage: "book.fill")
                }

            ProfileView()
                .tabItem {
                    Label("Profile", systemImage: "person.fill")
                }
        }
        .tint(.blue)
    }
}

#Preview {
    ContentView()
}
