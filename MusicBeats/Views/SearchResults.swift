import SwiftUI

struct SearchResults: View {
    let searchTerm: String
    @State private var songs: [Song] = []
    private let songService: SongService = SongService()
    
    var body: some View {
        
        NavigationStack {
            
            VStack {
                // search view
                
                
                //results view
                List(songs) { song in
                    NavigationLink {
                        SongDetailView(song: song)
                    } label: {
                        Text(song.title)
                    }
                }// list
            }// vstack
            .navigationTitle("Results for: \(searchTerm)")
            .navigationBarTitleDisplayMode(.inline)
            .task {
               await performSearch()
            }
            
        }// nav stack
        
    }// body
    
    
    func performSearch() async {
        do {
            songs = try await songService.searchSongs(term: searchTerm)
            print(songs)
        } catch {
            print("error searching for: \(searchTerm)")
            print(error)
        }
    }
}

#Preview {
    SearchResults(searchTerm: "beats")
}
