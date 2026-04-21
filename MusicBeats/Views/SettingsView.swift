import SwiftUI

struct SettingsView: View {
    @EnvironmentObject private var authService: AuthService
    @State private var email: String = "user@email.com"
    
    var body: some View {
        VStack(spacing: 20) {
            Text("Settings")
                .font(.largeTitle)
                .fontWeight(.bold)
            
            VStack(alignment: .leading, spacing: 12) {
                Text("Email")
                    .font(.headline)
                Text(email)
                    .foregroundColor(.gray)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
            .background(Color.gray.opacity(0.1))
            .cornerRadius(12)
            
            Button("Change Password") {
                print("Change Password tapped")
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color.purple)
            .foregroundColor(.white)
            .cornerRadius(12)
            
            Button("Delete Account") {
                print("Delete Account tapped")
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color.red)
            .foregroundColor(.white)
            .cornerRadius(12)
            
            Button("Sign Out") {
                do {
                    try authService.signOut()
                } catch {
                    print("error signing out: \(error.localizedDescription)")
                }
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color.purple)
            .foregroundColor(.white)
            .cornerRadius(12)
        }
    }
}
        //.padding()



// Placeholder Login View
struct LoginView: View {
    //@EnvironmentObject var appState: AppState
    
    var body: some View {
        VStack(spacing: 20) {
            Text("Login")
                .font(.largeTitle)

            Button("Sign In") {
                //appState.isLoggedIn = true
            }
            .padding()
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(10)
        }
    }
}
#Preview {
    SettingsView()
        .preferredColorScheme(.dark)
}
