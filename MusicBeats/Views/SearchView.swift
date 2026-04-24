import SwiftUI

struct SearchView: View {

    @State private var searchText: String = ""
    @State private var selectedTab: String = "home"
    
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
                else if selectedTab == "favorites" {
                    FavoritesView()
                }
                else if selectedTab == "profile" {
                        ProfileView()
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


#Preview {
    SearchView()
}
