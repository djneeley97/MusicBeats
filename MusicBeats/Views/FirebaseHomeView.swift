import SwiftUI


struct FirebaseHomeView: View {
    @EnvironmentObject private var authService: AuthService
    
    var body: some View {
        
        NavigationStack {
            
            ZStack {
                Group {
                    SearchView()
                }
            }
        }
    }
}

#Preview {
    FirebaseHomeView()
        .preferredColorScheme(.dark)
}
