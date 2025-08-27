import SwiftUI

class UnitManager: ObservableObject {
    enum UnitSystem: String, CaseIterable, Identifiable {
        case metric = "Metric"
        case imperial = "Imperial"

        var id: String { self.rawValue }
    }

    @Published var system: UnitSystem {
        didSet {
            UserDefaults.standard.set(system.rawValue, forKey: "unitSystem")
        }
    }

    init() {
        let saved = UserDefaults.standard.string(forKey: "unitSystem")
        self.system = UnitSystem(rawValue: saved ?? "Metric") ?? .metric
    }
}
