import SwiftUI
import CoreData
import FirebaseCore


class AppDelegate: NSObject, UIApplicationDelegate {
  func application(_ application: UIApplication,
                   didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey : Any]? = nil) -> Bool {
    FirebaseApp.configure()
      print(URL.documentsDirectory)
    return true
  }
}

@main
struct MusicBeatsApp: App {
    
    @UIApplicationDelegateAdaptor(AppDelegate.self) var delegate
    @StateObject private var authService = AuthService()
    
    @AppStorage("isLoggedIn") private var isLoggedIn: Bool = false
    
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            
            
            
            
            
            
            if authService.user == nil {
                FirebaseLoginView()
                    .preferredColorScheme(.dark)
            }
            else {
                FirebaseHomeView()
                    .preferredColorScheme(.dark)
            }
        }
        .environmentObject(authService)
    }
}
