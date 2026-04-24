import SwiftUI

struct Beat: Identifiable, Equatable {
    let id: UUID
    var title: String
    var artist: String
    var isFavorite: Bool
}

struct FavoritesView: View {
    @State private var favorites: [Beat] = [
        Beat(id: UUID(), title: "Trap Beat - Dark Vibes", artist: "Producer One", isFavorite: true),
        Beat(id: UUID(), title: "Lo-fi Chill", artist: "BeatSmith", isFavorite: true),
        Beat(id: UUID(), title: "Afro Groove", artist: "DJ Kola", isFavorite: true)
    ]

    var body: some View {
        NavigationView{
            ZStack {
                Color.black.ignoresSafeArea()
                
                if favorites.isEmpty {
                    VStack(spacing: 12) {
                        Image(systemName: "heart")
                            .font(.system(size: 42))
                            .foregroundColor(.gray)
                        Text("No favorites yet")
                            .foregroundColor(.gray)
                            .font(.headline)
                    }
                } else {
                    ScrollView {
                        LazyVStack(spacing: 5) {
                            ForEach(favorites) { beat in
                                BeatRow(beat: beat) { toggledBeat in
                                    // if heart is unfavorited, remove from list
                                    if let idx = favorites.firstIndex(of: toggledBeat) {
                                        if favorites[idx].isFavorite == false {
                                            favorites.remove(at: idx)
                                        } else {
                                            favorites[idx] = toggledBeat
                                        }
                                    }
                                }
                            }
                        }
                        .padding()
                    }
                }
            }
        }
        .navigationTitle("Favorited Tracks")
        .navigationBarTitleDisplayMode(.inline)
    }
}

private struct BeatRow: View {
    @State var beat: Beat
    var onChange: (Beat) -> Void
    var body: some View {
        HStack(spacing: 15) {
            // Thumbnail placeholder
            RoundedRectangle(cornerRadius: 10)
                .fill(Color.gray)
                .frame(width: 60, height: 60)

            VStack(alignment: .leading, spacing: 5) {
                Text(beat.title)
                    .foregroundColor(.white)
                    .font(.headline)
                Text(beat.artist)
                    .foregroundColor(.gray)
                    .font(.subheadline)
            }

            Spacer()

            // Heart toggle
            Button(action: {
                beat.isFavorite.toggle()
                onChange(beat)
            }) {
                Image(systemName: beat.isFavorite ? "heart.fill" : "heart")
                    .foregroundColor(beat.isFavorite ? .red : .gray)
                    .font(.title2)
            }

            // Play button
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
    FavoritesView()
}

