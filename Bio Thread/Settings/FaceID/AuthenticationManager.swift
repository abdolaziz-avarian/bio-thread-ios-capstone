import LocalAuthentication
import SwiftUI

class AuthenticationManager: ObservableObject {
    @Published var isUnlocked = false
    @Published var authFailed = false
    @AppStorage("useFaceID") private var useFaceID = true

    func authenticate() {
        guard useFaceID else {
            isUnlocked = true
            return
        }

        let context = LAContext()
        var error: NSError?

        if context.canEvaluatePolicy(.deviceOwnerAuthentication, error: &error) {
            let reason = "Authenticate to access your health data."

            context.evaluatePolicy(.deviceOwnerAuthentication, localizedReason: reason) { success, authenticationError in
                DispatchQueue.main.async {
                    if success {
                        self.isUnlocked = true
                    } else {
                        self.authFailed = true
                    }
                }
            }
        } else {
            DispatchQueue.main.async {
                self.authFailed = true
            }
        }
    }
}
