import SwiftUI

struct AuthenticationView: View {
    @EnvironmentObject var auth: AuthenticationManager

    var body: some View {
        VStack {
            Image(systemName: "lock.shield")
                .font(.system(size: 64))
                .padding()

            Text("Unlock to continue")
                .font(.headline)

            Button(action: {
                auth.authenticate()
            }) {
                Text("Unlock")
                    .font(.title2)
                    .padding()
                    .background(Color.accentColor)
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }
        }
    }
}
