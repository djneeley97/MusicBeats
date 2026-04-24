import SwiftUI
import SwiftData
 
struct FirebaseSignupView: View {
    @EnvironmentObject private var authService: AuthService
    
    @State private var email: String = ""
    @State private var password:String = ""
 
 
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
 
 
                        Text("Sign Up")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .foregroundStyle(Color(hex:"#ffffff"))
 
 
                        Text("Create an account to continue")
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
                    Button(action: performSignup) {
                        Text("Sign up")
                            .foregroundStyle(.white)
                            .frame(maxWidth:.infinity)
                            .padding()
                            .background(Color.purple)
                            .cornerRadius(10)
                            .padding(.horizontal, 80)
                    }
                    .padding(.top, 30)
 
 
 
                    Spacer()
                }
 
            } // zstack
        }
    } // body end
 
    private func performSignup() {
        Task {
            do{
                try await authService.createAccount(email: email, password: password)
            } catch {
                print("Error on signup: \(error.localizedDescription)")
            }
        }
    }
}
 
#Preview {
    FirebaseSignupView()
        .preferredColorScheme(.dark)
}
 
 
 
 
 
