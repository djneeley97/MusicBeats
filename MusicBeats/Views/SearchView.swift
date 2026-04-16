import SwiftUI

struct SearchView: View {

    @State private var searchText: String = ""
    @State private var selectedTab: String = ""
    
    let trending = ["Hip Hop", "R&B", "Drill", "Trap", "Lo-fi", "Afrobeats"]
    
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Search Bar
                if selectedTab == "search" {
                    HStack {
                        Image(systemName: "magnifyingglass")
                            .foregroundColor(.purple)
                        
                        TextField("Search artists, beats...", text: $searchText)
                            .foregroundColor(.white)
                    }
                    .padding()
                    .background(Color.gray.opacity(0.2))
                    .cornerRadius(12)
                    .padding()
                    
                    ScrollView {
                        VStack(alignment: .leading, spacing: 20) {
                            
                            // Trending Section
                            Text("Trending Tags")
                                .foregroundColor(.white)
                                .font(.title2)
                                .bold()
                            
                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack {
                                    ForEach(trending, id: \.self) { item in
                                        Text(item)
                                            .padding(.horizontal, 16)
                                            .padding(.vertical, 10)
                                            .background(Color.purple)
                                            .foregroundColor(.white)
                                            .cornerRadius(20)
                                    }
                                }
                            }
                            
                            // Recommended Beats
                            Text("Recommended Beats")
                                .foregroundColor(.white)
                                .font(.title2)
                                .bold()
                            
                            VStack(spacing: 15) {
                                ForEach(0..<10) { _ in
                                    BeatCard()
                                }
                            }
                        }
                        .padding()
                    }
                } // if search
                else if selectedTab == "home" {
                   HomePage()
                } // if home
                else {
                    // Placeholder for other tabs
                    Spacer()
                    Text(selectedTab.capitalized)
                        .foregroundColor(.white)
                        .font(.largeTitle)
                    Spacer()
                }
                
                Spacer(minLength: 70) // Space for tab bar
            }
            
            // Bottom Navigation Bar
            VStack {
                Spacer()
                CustomTabBar(selectedTab: $selectedTab)
            }
        }
    }
}

struct BeatCard: View {
    var body: some View {
        HStack(spacing: 15) {
            
            RoundedRectangle(cornerRadius: 10)
                .fill(Color.gray)
                .frame(width: 60, height: 60)
            
            VStack(alignment: .leading, spacing: 5) {
                Text("Trap Beat - Dark Vibes")
                    .foregroundColor(.white)
                    .font(.headline)
                
                Text("Producer Name")
                    .foregroundColor(.gray)
                    .font(.subheadline)
            }
            
            Spacer()
            
            Image(systemName: "heart.fill")
                .foregroundColor(.red)
                .font(.title2)
            
            Image(systemName: "play.circle.fill")
                .foregroundColor(.purple)
                .font(.title2)
        }
        .padding()
        .background(Color.gray.opacity(0.15))
        .cornerRadius(12)
    }
}

//struct CustomTabBar: View {
//    @Binding var selectedTab: String
//    
//    var body: some View {
//        ZStack {
//            
//            HStack {
//                TabBarButton(icon: "house", title: "Home", selectedTab: $selectedTab)
//                
//                Spacer().frame(width: 30)
//                
//                TabBarButton(icon: "magnifyingglass", title: "Search", selectedTab: $selectedTab)
//                
//                Spacer().frame(width: 100)
//                
//                TabBarButton(icon: "heart", title: "Favorites", selectedTab: $selectedTab)
//                
//                Spacer().frame(width: 20)
//                
//                TabBarButton(icon: "person", title: "Profile", selectedTab: $selectedTab)
//                
//            }
//            .padding(.horizontal)
//            .padding(.top, 5)
//            .padding(.bottom, 5)
//            .background(Color.black)
//            
//            // Floating Button
//            Button(action: {
//                print("Upload tapped")
//            }) {
//                ZStack {
//                    Circle()
//                        .fill(Color.purple)
//                        .frame(width: 70, height: 70)
//                        
//                    
//                    Image(systemName: "plus")
//                        .font(.title)
//                        .foregroundColor(.white)
//                }
//            }
//        }
//    }
//}
//struct TabBarButton: View {
//    let icon: String
//    let title: String
//    @Binding var selectedTab: String
//    
//    var body: some View {
//        Button(action: {
//            withAnimation {
//                selectedTab = title.lowercased()
//            }
//        }) {
//            VStack(spacing: 4) {
//                Image(systemName: icon)
//                    .font(.system(size: 18))
//                
//                Text(title)
//                    .font(.caption)
//            }
//            .foregroundColor(selectedTab == title.lowercased() ? .purple : .gray)
//        }
//    }
//}
#Preview {
    SearchView()
}
