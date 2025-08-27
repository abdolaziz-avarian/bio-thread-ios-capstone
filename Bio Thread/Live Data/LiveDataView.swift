import SwiftUI
import Foundation
import FirebaseDatabase


struct LiveDataView: View {
    @EnvironmentObject var units: UnitManager
    
    @State private var healthData: HealthData?
    
    var age: Int = 25
    var height: Int = 175
    var weight: Int = 111
    
    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                LiveDataCard(
                    title: Text("Heart Rate"),
                    value: "\(healthData?.heartRate ?? 0) BPM",
                    icon: "heart.fill",
                    iconColor: .red
                )
                
                LiveDataCard(
                    title: Text("Blood Oxygen"),
                    value: "\(healthData?.bloodOxygen ?? 0) SpO2",
                    icon: "heart.fill",
                    iconColor: .pink
                )

                LiveDataCard(
                    title: Text("Temperature"),
                    value: healthData?.temperature.toTemperature(using: units.system) ?? "N/A",
                    icon: "thermometer",
                    iconColor: .orange
                )

                LiveDataCard(
                    title: Text("Blood Pressure"),
                    value: healthData?.bloodPressure ?? "N/A",
                    icon: "waveform.path.ecg",
                    iconColor: .purple
                )
                
                LiveDataCard(
                    title: Text("Bio-Impedance"),
                    value: "\(healthData?.bioImpedance ?? 0) Ω",
                    icon: "bolt.fill",
                    iconColor: .yellow
                )
                
                LiveDataCard(
                    title: Text("Stress Level"),
                    value: healthData?.stressLevel ?? "N/A",
                    icon: "figure.walk",
                    iconColor: .teal
                )
                
                LiveDataCard(
                    title: Text("Respiratory Rate"),
                    value: "\(healthData?.respiratoryRate ?? 0) breaths/min",
                    icon: "lungs.fill",
                    iconColor: .pink
                )
                
                LiveDataCard(
                    title: Text("Conductivity"),
                    value: "\(healthData?.conductivity ?? 0.0)",
                    icon: "drop.fill",
                    iconColor: .blue
                )
                
                LiveDataCard(
                    title: Text("Glucose"),
                    value: "\(healthData?.glucose ?? "N/A")" ,
                    icon: "drop.fill",
                    iconColor: .blue
                )

                LiveDataCard(
                    title: Text("Step Count"),
                    value: "\(healthData?.stepCount ?? 0)",
                    icon: "figure.walk",
                    iconColor: .green
                )
                
                LiveDataCard(
                    title: Text("Calories Burnt"),
                    value: "\(healthData?.caloriesBurnt ?? 0)",
                    icon: "figure.walk",
                    iconColor: .green
                )
                
                LiveDataCard(
                    title: Text("Hydration"),
                    value: "\(healthData?.hydration ?? "N/A")",
                    icon: "drop.fill",
                    iconColor: .blue
                )
                
                
       
}
            .padding(.horizontal, 16)
        }
        .background(Color(.systemGray6))
        .onAppear {
                FirebaseManager.shared.observeLatestHealthData { dataDict in
                    DispatchQueue.main.async {
                        if let data = dataDict {
                                        print("Received health data: \(data)")
                                        self.healthData = data
                                    } else {
                                        print("Failed to parse health data")
                                    }
                    }
                }
            }
        
        
    }
}

struct LiveDataCard: View {
    var title: Text
    var value: String
    var icon: String
    var iconColor: Color

    var body: some View {
        HStack {
            Image(systemName: icon)
                .font(.system(size: 30))
                .foregroundColor(iconColor)
                .padding()

            VStack(alignment: .leading) {
                title
                    .font(.headline)
                    .foregroundColor(Color(.secondaryLabel))

                Text(value)
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(Color(.label))
            }

            Spacer()
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.1), radius: 4, x: 0, y: 2)
    }
}
