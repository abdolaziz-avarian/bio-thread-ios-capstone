import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            NavigationView {
                LiveDataView()
                    .navigationTitle(Text("Live Data"))
            }
            .tabItem {
                Label("Live Data", systemImage: "heart.fill")
            }

            NavigationView {
                AIChatView()
                    .navigationTitle(Text("AI Chat"))
            }
            .tabItem {
                Label("AI Chat", systemImage: "bubble.left.and.bubble.right")
            }

            NavigationView {
                DoctorChatView()
                    .navigationTitle(Text("Doctor Chat"))
            }
            .tabItem {
                Label("Doctor Chat", systemImage: "person.text.rectangle")
            }

            NavigationView {
                SettingsView()
                    .navigationTitle(Text("Settings"))
            }
            .tabItem {
                Label("Settings", systemImage: "gearshape.fill")
            }
        }
        .accentColor(.blue)
    }
}
