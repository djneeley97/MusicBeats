import SwiftUI

struct ProfileView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    // Header Section
                    ZStack(alignment: .topTrailing) {
                        Image("whitecar")
                            .resizable()
                            .scaledToFill()
                            .frame(height: 220)
                            .clipped()

                        NavigationLink(destination: SettingsView()) {
                            Image(systemName: "gearshape.fill")
                                .foregroundColor(.purple)
                                .padding()
                                .background(Color.black.opacity(0.8))
                                .clipShape(Circle())
                        }
                        .padding()

                        HStack {
                            Image("spaceman")
                                .resizable()
                                .scaledToFill()
                                .frame(width: 80, height: 80)
                                .clipShape(Circle())
                                .overlay(Circle().stroke(Color.white, lineWidth: 3))
                                .shadow(radius: 5)
                                .offset(y: 120)
                            Spacer()
                        }
                        .padding(.leading)
                    }
                    .frame(height: 220)
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Bio")
                            .font(.headline)
                            .padding(.horizontal)
                        
                        Text("Music lover. Creating vibes and discovering new sounds every day.")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                            .padding(.horizontal)
                    }

                                    // Location Section
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Location")
                            .font(.headline)
                            .padding(.horizontal)
                        
                        HStack {
                            Image(systemName: "location.fill")
                                .foregroundColor(.gray)
                            Text("Dayton, Ohio")
                                .font(.subheadline)
                                .foregroundColor(.gray)
                            Spacer()
                        }
                        .padding(.horizontal)
                    }
                    
                    // Favorite Tracks Section
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Favorite Tracks")
                            .font(.headline)
                            .padding(.horizontal)

                        ForEach(0..<3) { index in
                            SongRow(title: "Favorite Song \(index + 1)", artist: "Artist \(index + 1)")
                        }
                    }

                    // Recently Played Section
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Recently Played")
                            .font(.headline)
                            .padding(.horizontal)

                        ForEach(0..<3) { index in
                            SongRow(title: "Recent Song \(index + 1)", artist: "Artist \(index + 1)")
                        }
                    }
                }
            }
            .edgesIgnoringSafeArea(.top)
        }
    }
}

struct SongRow: View {
    let title: String
    let artist: String

    var body: some View {
        HStack(spacing: 12) {
            Rectangle()
                .fill(Color.gray.opacity(0.3))
                .frame(width: 50, height: 50)
                .cornerRadius(8)

            VStack(alignment: .leading) {
                Text(title)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                Text(artist)
                    .font(.caption)
                    .foregroundColor(.gray)
            }
            Spacer()
        }
        .padding(.horizontal)
    }
}

struct ProfileView_Previews: PreviewProvider {
    static var previews: some View {
        ProfileView()
    }
}

#Preview {
    ProfileView()
        .preferredColorScheme(.dark)
}
