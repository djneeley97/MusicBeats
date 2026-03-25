import Foundation
import FirebaseAuth
import Combine

@MainActor
final class AuthService: ObservableObject {
    @Published private(set) var user: User?
    
    private var authStateListener: AuthStateDidChangeListenerHandle?
    
    init() {
        user = Auth.auth().currentUser
        
        authStateListener = Auth.auth().addStateDidChangeListener { [weak self] _, user in self?.user = user
        }
    }
    
    // TODO: deinit
    
    
    func createAccount(email: String, password: String) async throws {
        let result = try await Auth.auth().createUser(withEmail: email, password: password)
        print("firebase user created!")
        user = result.user
    }
    
    
    func signIn(email: String, password: String) async throws {
        let result = try await Auth.auth().signIn(withEmail: email, password: password)
        print("Logged in successfully")
        user = result.user
    }
    
    func signOut() throws {
        try Auth.auth().signOut()
        print("Logged out successfully")
        user = nil 
    }
}
