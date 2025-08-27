import Foundation
import SwiftUI

extension Double {
    
    // Temperature
    func toTemperature(using system: UnitManager.UnitSystem) -> String {
            switch system {
            case .metric:
                return String(format: "%.1f %@", self, NSLocalizedString("unit_temperature_celsius", comment: ""))
            case .imperial:
                let fahrenheit = (self * 9 / 5) + 32
                return String(format: "%.1f %@", fahrenheit, NSLocalizedString("unit_temperature_fahrenheit", comment: ""))
            }
        }

    // Glucose
    func toGlucose(using system: UnitManager.UnitSystem) -> String {
        switch system {
        case .metric:
            return String(format: "%.2f %@", self / 18.0, "mmol/L") // Metric uses mmol/L
        case .imperial:
            return String(format: "%.0f %@", self, "mg/dL") // mperial uses mg/dL
        }
    }

    // Weight
    func toWeight(using system: UnitManager.UnitSystem) -> String {
        switch system {
        case .metric:
            return String(format: "%.1f %@", self, NSLocalizedString("unit_weight_kg", comment: ""))
        case .imperial:
            let pounds = self * 2.20462
            return String(format: "%.1f %@", pounds, NSLocalizedString("unit_weight_lb", comment: ""))
        }
    }

    // Height
    func toHeight(using system: UnitManager.UnitSystem) -> String {
        switch system {
        case .metric:
            return String(format: "%.0f %@", self, NSLocalizedString("unit_height_cm", comment: ""))
        case .imperial:
            let totalInches = self / 2.54
            let feet = Int(totalInches / 12)
            let remainingInches = Int(totalInches.truncatingRemainder(dividingBy: 12).rounded())
            return "\(feet)′\(remainingInches)″"
        }
    }

    // Distance
    func toDistance(using system: UnitManager.UnitSystem) -> String {
        switch system {
        case .metric:
            return String(format: "%.1f %@", self, NSLocalizedString("unit_distance_km", comment: ""))
        case .imperial:
            let miles = self * 0.621371
            return String(format: "%.1f %@", miles, NSLocalizedString("unit_distance_miles", comment: ""))
        }
    }
}
