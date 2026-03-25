import SwiftUI


struct FirebaseHomeView: View {
    @EnvironmentObject private var authService: AuthService
    
    var body: some View {
        
        NavigationStack {
            
            ZStack {
                
                Backgrounds.gradient3.ignoresSafeArea()
                
                VStack {
                    
                    Text("MusicBeats")
                        .font(.largeTitle)
                    
                }
                
                
            }
            .toolbar {
                ToolbarItem {
                    Button("Logout", systemImage: "rectangle.portrait.and arrow.right"){
                        do {
                            try authService.signOut()
                        } catch {
                            print("error signing out: \(error.localizedDescription)")
                        }
                    }
                }
            }
        }
    }
}

#Preview {
    FirebaseHomeView()
}
