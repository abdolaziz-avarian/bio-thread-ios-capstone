import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var locale: LocalizationManager
    @EnvironmentObject var theme: AppColorSchemeManager
    @EnvironmentObject var units: UnitManager
    @AppStorage("useFaceID") private var useFaceID = true

    @State private var notificationsEnabled = true
    @State private var selectedUnits = "Metric"

    var body: some View {
        Form {
            Section(header: Text("Account")) {
                Label("Logged in as: Guest", systemImage: "person.circle")
            }

            Section(header: Text("Preferences")) {
                
                Toggle(isOn: $useFaceID) {
                    Label("Use Face ID to Unlock", systemImage: "faceid")
                }
                
                Toggle(isOn: $notificationsEnabled) {
                    Label("Enable Notifications", systemImage: "bell.fill")
                }

                Picker("Units", selection: $units.system) {
                    ForEach(UnitManager.UnitSystem.allCases) { system in
                        Text(system.rawValue).tag(system)
                    }
                }
                .pickerStyle(SegmentedPickerStyle())

                Picker("Language", selection: $locale.currentLanguage) {
                    Text("English").tag("en")
                    Text("Arabic").tag("ar")
                }
                .pickerStyle(MenuPickerStyle())

                Toggle(isOn: $theme.isDarkMode) {
                    Label("Dark Mode", systemImage: "moon.fill")
                }
            }

            Section {
                Button(role: .destructive) {
                    print("Log out tapped")
                } label: {
                    Label("Log Out", systemImage: "arrow.backward.circle")
                }
            }
        }
        .navigationTitle(Text("Settings"))
    }
}
