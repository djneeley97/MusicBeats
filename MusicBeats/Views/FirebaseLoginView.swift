import SwiftUI
import SwiftData
 
struct FirebaseLoginView: View {
    @EnvironmentObject private var authService: AuthService
    
    @State private var email: String = ""
    @State private var password:String = ""
 
    @State private var showSignup: Bool = false
 
    var body: some View {
 
        NavigationStack {
 
            ZStack {
                
 
                //Backgrounds.gradient1.ignoresSafeArea()
 
                VStack {
 
                    // title
                    VStack {
                        Image(systemName: "person.circle.fill")
                            .resizable()
                            .foregroundStyle(.gray)
                            .frame(width: 60, height: 60)
 
 
                        Text("Login")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .foregroundStyle(Color(hex:"#ffffff"))
 
 
                        Text("Use your existing account")
                            .font(.subheadline)
                            .foregroundStyle(Color(hex:"#D7D7D7"))
                    }
                    .padding(.bottom, 40)
 
                    // form
                    VStack(spacing: 20) {
 
                        // email
                        VStack(alignment: .leading) {
                            Text("Email")
                                .font(.subheadline)
                                .foregroundStyle(.white)
                                .fontWeight(.medium)
 
                            TextField("Your email", text: $email)
                                .textFieldStyle(.plain)
                                .keyboardType(.emailAddress)
                                .padding()
                                .background(.gray.opacity(0.8))
                                .cornerRadius(10)
 
                        }
 
                        // password
                        VStack(alignment: .leading) {
                            Text("Password")
                                .font(.subheadline)
                                .foregroundStyle(.white)
                                .fontWeight(.medium)
 
                            SecureField("Your password", text: $password)
                                .textFieldStyle(.plain)
                                .textInputAutocapitalization(.never)
                                .padding()
                                .background(.gray.opacity(0.8))
                                .cornerRadius(10)
 
                        }
 
                    } // form
                    .padding(.horizontal, 20)
 
                    // button
                    Button(action: performLogin) {
                        Text("Login")
                            .foregroundStyle(.white)
                            .frame(maxWidth:.infinity)
                            .padding()
                            .background(Color.purple)
                            .cornerRadius(10)
                            .padding(.horizontal, 80)
                    }
                    .padding(.top, 30)
                    .padding(.bottom, 20)
                    
                    
                    Divider()
                    
                    VStack {
                        Text("Don't have an account?")
                            .font(.subheadline)
                            .foregroundStyle(.white)
                            .padding(.bottom, 10)
                        
                        Button(action: { showSignup = true }) {
                            Text("Sign up")
                                .foregroundStyle(.white)
                                .padding()
                                .padding(.horizontal, 50)
                                .buttonStyle(.plain)
                                .background(.purple)
                                .cornerRadius(10)
                        }
                    }
                    .padding(.top, 20)
                    
 
                    Spacer()
                }
 
            }
            .navigationDestination(isPresented: $showSignup) {
                FirebaseSignupView()
                    .preferredColorScheme(.dark)
            }
        }
    } // body end
 
    private func performLogin() {
        Task {
            do{
                try await authService.signIn(email: email, password: password)
            } catch {
                print("Error on login: \(error.localizedDescription)")
            }
        }
    }
}
 
#Preview {
    FirebaseLoginView()
        .preferredColorScheme(.dark)
}
 
 
 
 
 
