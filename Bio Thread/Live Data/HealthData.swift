import Foundation

struct HealthData: Identifiable {
    let id = UUID()
    let timestamp: TimeInterval
    let heartRate: Int
    let bloodOxygen: Double
    let temperature: Double
    let bloodPressure: String
    let bioImpedance: Int
    let stressLevel: String
    let respiratoryRate: Int
    let conductivity: Double
    let stepCount: Int
    let hydration: String
    let age: Int
    let height: Double
    let weight: Double

    // Randomly generated NIR value for simulation
    let nirReading: UInt16 = UInt16(Int.random(in: 10000...35000))

    // Glucose classification based on NIR and impedance
    var glucose: String {
        classifyGlucoseLevel(nir: nirReading, impedance: Double(bioImpedance))
    }

    var caloriesBurnt: Double {
        calculateCalories()
    }

    func calculateCalories() -> Double {
        let caloriesPerMinute = ((0.6309 * Double(heartRate)) +
                                 (0.1988 * weight) +
                                 (0.2017 * Double(age)) - 55.0969) / 4.184
        let stepCalories = Double(stepCount) * 0.04
        return max(caloriesPerMinute + stepCalories, 0.0)
    }

    func classifyGlucoseLevel(nir: UInt16, impedance: Double) -> String {
        if nir > 30000 && impedance < 550 {
            return "Very High Glucose"
        } else if nir > 25000 && impedance < 600 {
            return "High Glucose"
        } else if nir > 20000 && impedance < 650 {
            return "Normal Glucose"
        } else if nir > 15000 && impedance < 700 {
            return "Low Glucose"
        } else {
            return "Very Low Glucose"
        }
    }

    init?(dict: [String: Any]) {
        guard
            let timestamp = dict["timestamp"] as? TimeInterval,
            let heartRate = dict["heart_rate"] as? Int,
            let bloodOxygen = dict["spo2"] as? Double,
            let temperature = dict["temperature"] as? Double,
            let bioImpedance = dict["bio_impedance"] as? Int,
            let stressLevel = dict["stress_level"] as? String,
            let respiratoryRateRaw = dict["respiratory_rate"],
            let conductivityRaw = dict["gsr_value"]
        else {
            return nil
        }

        // Optional or default values
        let bloodPressure = dict["blood_pressure"] as? String ?? "N/A"
        let hydration = dict["hydration_status"] as? String ?? "N/A"
        let stepCount = dict["step_count"] as? Int ?? 0
        let age = dict["age"] as? Int ?? 25
        let height = dict["height"] as? Double ?? 175
        let weight = dict["weight"] as? Double ?? 115

        // Cast respiratory rate
        let respiratoryRate: Int
        if let doubleValue = respiratoryRateRaw as? Double {
            respiratoryRate = Int(doubleValue)
        } else if let stringValue = respiratoryRateRaw as? String,
                  let doubleValue = Double(stringValue) {
            respiratoryRate = Int(doubleValue)
        } else {
            respiratoryRate = 0
        }

        let conductivity: Double
        if let doubleValue = conductivityRaw as? Double {
            conductivity = doubleValue
        } else if let intValue = conductivityRaw as? Int {
            conductivity = Double(intValue)
        } else {
            conductivity = 0.0
        }

        self.timestamp = timestamp
        self.heartRate = heartRate
        self.bloodOxygen = bloodOxygen
        self.temperature = temperature
        self.bloodPressure = bloodPressure
        self.bioImpedance = bioImpedance
        self.stressLevel = stressLevel
        self.respiratoryRate = respiratoryRate
        self.conductivity = conductivity
        self.stepCount = stepCount
        self.hydration = hydration
        self.age = age
        self.height = height
        self.weight = weight
    }
}
