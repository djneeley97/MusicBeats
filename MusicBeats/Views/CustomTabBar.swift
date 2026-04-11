import SwiftUI

struct CustomTabBar: View {
    @Binding var selectedTab: String
    
    var body: some View {
        ZStack {
            
            HStack {
                TabBarButton(icon: "house", title: "Home", selectedTab: $selectedTab)
                
                Spacer().frame(width: 30)
                
                TabBarButton(icon: "magnifyingglass", title: "Search", selectedTab: $selectedTab)
                
                Spacer().frame(width: 100)
                
                TabBarButton(icon: "heart", title: "Favorites", selectedTab: $selectedTab)
                
                Spacer().frame(width: 20)
                
                TabBarButton(icon: "person", title: "Profile", selectedTab: $selectedTab)
                
            }
            .padding(.horizontal)
            .padding(.top, 5)
            .padding(.bottom, 5)
            .background(Color.black)
            
            // Floating Button
            Button(action: {
                print("Upload tapped")
            }) {
                ZStack {
                    Circle()
                        .fill(Color.purple)
                        .frame(width: 70, height: 70)
                        
                    
                    Image(systemName: "plus")
                        .font(.title)
                        .foregroundColor(.white)
                }
            }
        }
    }
}

