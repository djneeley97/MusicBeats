import SwiftUI

struct BeatCardSmall: View {
    var imageName: String
    var title: String
    var artist: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            
            // Album Art
            ZStack(alignment: .topTrailing) {
                Image(imageName)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 160, height: 160)
                    .clipped()
                    .cornerRadius(12)
                
                // Optional overlay (like a subtle gradient)
                LinearGradient(
                    gradient: Gradient(colors: [Color.black.opacity(0.0), Color.black.opacity(0.4)]),
                    startPoint: .center,
                    endPoint: .bottom
                )
                .cornerRadius(12)
            }
            
            // Song Title
            Text(title)
                .font(.system(size: 14, weight: .semibold))
                .foregroundColor(.white)
                .lineLimit(1)
            
            // Artist Name
            Text(artist)
                .font(.system(size: 12))
                .foregroundColor(.gray)
        }
        .frame(width: 160)
    }
}
