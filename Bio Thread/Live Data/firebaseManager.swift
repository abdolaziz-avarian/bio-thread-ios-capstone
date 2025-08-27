import Foundation
import FirebaseDatabase

class FirebaseManager {
    static let shared = FirebaseManager()
    private let ref = Database.database().reference()
    private var lastKey: String?

    private init() {}

    func observeLatestHealthData(completion: @escaping (HealthData?) -> Void) {
        ref.child("data").observe(.value) { snapshot in
            var lastSnapshot: DataSnapshot?

            for child in snapshot.children {
                if let childSnapshot = child as? DataSnapshot {
                    lastSnapshot = childSnapshot
                }
            }

            if let lastSnapshot = lastSnapshot,
               let lastValue = lastSnapshot.value as? [String: Any] {
                self.lastKey = lastSnapshot.key  // Save key
                print("Latest Data: \(lastValue)")
                let healthData = HealthData(dict: lastValue)
                print(healthData)
                completion(healthData)
            } else {
                completion(nil)
            }
        }
    }

    func updatePatientInfo(age: Int, height: Double, weight: Double) {
        guard let key = lastKey else {
            print("No data key found to update.")
            return
        }

        let updateData: [String: Any] = [
            "age": age,
            "height": height,
            "weight": weight
        ]

        ref.child("data").child(key).updateChildValues(updateData) { error, _ in
            if let error = error {
                print("Failed to update: \(error.localizedDescription)")
            } else {
                print("Patient info updated successfully.")
            }
        }
    }
}
