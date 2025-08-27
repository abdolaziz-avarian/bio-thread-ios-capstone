import SwiftUI
import FirebaseCore

class AppDelegate: NSObject, UIApplicationDelegate {
  func application(_ application: UIApplication,
                   didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey : Any]? = nil) -> Bool {
    FirebaseApp.configure()
    return true
  }
}

@main
struct BioThreadApp: App {
    @StateObject private var locale = LocalizationManager()
    @StateObject private var theme = AppColorSchemeManager()
    @StateObject private var units = UnitManager()

    @UIApplicationDelegateAdaptor(AppDelegate.self) var delegate
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(locale)
                .environmentObject(theme)
                .environmentObject(units)
                .preferredColorScheme(theme.colorScheme)
        }
    }
}
