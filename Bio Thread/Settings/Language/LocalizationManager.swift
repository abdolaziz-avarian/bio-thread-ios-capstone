import SwiftUI

class LocalizationManager: ObservableObject {
    @Published var currentLanguage: String {
        didSet {
            UserDefaults.standard.set(currentLanguage, forKey: "appLanguage")
            Bundle.setLanguage(currentLanguage)
        }
    }

    init() {
        let saved = UserDefaults.standard.string(forKey: "appLanguage") ??
                    Locale.current.language.languageCode?.identifier ?? "en"
        currentLanguage = saved
        Bundle.setLanguage(saved)
    }
}
