import SwiftUI

struct HomePage: View {
    @State private var selectedTab = "Home"
    
    
    
    let hipHop = [
        ("migos", "Computers (Freestyle)", "Migos"),
        ("drake", "Nonstop", "Drake"),
        ("kendrick", "HUMBLE.", "Kendrick Lamar")
    ]
    
    let trap = [
        ("future", "Mask Off", "Future"),
        ("travis", "SICKO MODE", "Travis Scott"),
        ("youngthug", "Hot", "Young Thug")
    ]
    
    let rnb = [
        ("weeknd", "Blinding Lights", "The Weeknd"),
        ("sza", "Kill Bill", "SZA"),
        ("brent", "Trust", "Brent Faiyaz")
    ]
    
    let favorites = [
        ("jcole", "No Role Modelz", "J. Cole"),
        ("uzi", "XO TOUR Llif3", "Lil Uzi Vert")
    ]
    
    let history = [
        ("babykeem", "family ties", "Baby Keem"),
        ("don", "After Party", "Don Toliver")
    ]
    
    var body: some View {
            NavigationView {
                ZStack(alignment: .bottom) {
                    ScrollView {
                        VStack(alignment: .leading, spacing: 5) {
                            SectionView(title: "Trending in Hip-Hop", items: hipHop)
                            SectionView(title: "Trending in Trap", items: trap)
                            SectionView(title: "Trending in R&B", items: rnb)
                            SectionView(title: "Favorites", items: favorites)
                            SectionView(title: "Listening History", items: history)
                        } 
                        .padding()
                        // Add enough padding so content isn't hidden behind the tab bar
                        .padding(.bottom, 88)
                    }
                    .navigationTitle("Welcome to Music Beats")
                    .navigationBarTitleDisplayMode(.inline)
                    //.background(Color.black.ignoresSafeArea())
                }
            }
        }
    }
    
    
    struct SectionView: View {
        var title: String
        var items: [(String, String, String)]
        
        var body: some View {
            VStack(alignment: .leading, spacing: 12) {
                
                Text(title)
                    .font(.title3.bold())
                    .foregroundColor(.white)
                
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 16) {
                        ForEach(items, id: \.1) { item in
                            SectionItemCard(
                                imageName: item.0,
                                title: item.1,
                                subtitle: item.2
                            )
                        }
                    }
                }
            }
        }
    }
    
    private struct SectionItemCard: View {
        let imageName: String
        let title: String
        let subtitle: String
        
        var body: some View {
            VStack(alignment: .leading, spacing: 8) {
                // Artwork placeholder; if you have assets matching imageName, this will use them.
                ZStack {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.purple)
                    Image(imageName)
                        .resizable()
                        .scaledToFill()
                        .clipped()
                        .opacity(0.9)
                }
                .frame(width: 140, height: 140)
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .fill(Color.purple)
                    
                )
                
                Text(title)
                    .foregroundColor(.white)
                    .font(.headline)
                    .lineLimit(1)
                
                Text(subtitle)
                    .foregroundColor(.gray)
                    .font(.subheadline)
                    .lineLimit(1)
            }
            .frame(width: 140)
        }
    }
    #Preview {
        HomePage()
            .preferredColorScheme(.dark)
    }
