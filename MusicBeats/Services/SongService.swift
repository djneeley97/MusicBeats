import Foundation
import FirebaseFirestore

struct SongService {
    private let database = Firestore.firestore()
    private let collectionName = "songs"
    private let limit: Int = 30
    
    func fetchLatestSongs() async throws -> [Song] {
        
        let snapshot = try await database.collection(collectionName)
            .order(by: "createdAt", descending: true)
            .limit(to: limit)
            .getDocuments()
        
        print("data from firebase here")
        
        return snapshot.documents.compactMap {
            Song(documentID: $0.documentID, data: $0.data())
        }
    }
    
    func searchSongs(term:String) async throws -> [Song] {
        // normaize search term
        let normaizedTerm = term.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        //fetch data
        let snapshot = try await database.collection(collectionName)
            .whereField("searchTokens", arrayContains: normaizedTerm)
            .order(by: "createdAt", descending: true)
            .limit(to: limit)
            .getDocuments()
        
        print("data from firebase here")
        
        return snapshot.documents.compactMap {
            Song(documentID: $0.documentID, data: $0.data())
        }
    }
}
