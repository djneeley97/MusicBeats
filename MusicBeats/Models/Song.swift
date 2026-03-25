import Foundation
import FirebaseFirestore

struct Song: Identifiable, Hashable {
    let id: String
    let title: String
    let artistName: String
    let artistID: String
    let genre: String
    let price: Double
    let duration: String // seconds
    let storagePath: String // url to firebase storage
    let createdAt: Date
    let searchTokens: [String] // list of words that the song can be found by
    let tags: [String]
    
    init(
        id: String,
        title: String,
        artistName: String,
        artistID: String,
        genre: String,
        price: Double,
        duration: String,
        storagePath: String,
        createdAt: Date,
        searchTokens: [String],
        tags: [String]
    ) {
        self.id = id
        self.title = title
        self.artistName = artistName
        self.artistID = artistID
        self.genre = genre
        self.price = price
        self.duration = duration
        self.storagePath = storagePath
        self.createdAt = createdAt
        self.searchTokens = searchTokens
        self.tags = tags
    }
    
    init?(documentID: String, data:[String: Any]) {
            // Convert a Firebase object into a Swift model
            
        guard
                let title = data["title"] as? String,
                let artistName = data["artistName"] as? String,
                let artistID = data["artistID"] as? String,
                let genre = data["genre"] as? String,
                let price = data["price"] as? Double,
                let duration = data["duration"] as? String,
                let storagePath = data["storagePath"] as? String,
                let createdAt = data["createdAt"] as? Timestamp,
                let searchTokens = data["searchTokens"] as? [String],
                let tags = data["tags"] as? [String]
            else {
                return nil
            }
        
            self.id = documentID
            self.title = title
            self.artistName = artistName
            self.artistID = artistID
            self.genre = genre
            self.price = price
            self.duration = duration
            self.storagePath = storagePath
        self.createdAt = createdAt.dateValue()
            self.searchTokens = searchTokens
            self.tags = tags
            }
    
}
