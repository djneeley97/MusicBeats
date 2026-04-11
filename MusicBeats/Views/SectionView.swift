//struct SectionView: View {
//    var title: String
//    var items: [(String, String, String)]
//    
//    var body: some View {
//        VStack(alignment: .leading, spacing: 12) {
//            
//            Text(title)
//                .font(.title3.bold())
//                .foregroundColor(.white)
//            
//            ScrollView(.horizontal, showsIndicators: false) {
//                HStack(spacing: 16) {
//                    ForEach(items, id: \.1) { item in
//                        BeatCardSmall(
//                            imageName: item.0,
//                            title: item.1,
//                            artist: item.2
//                        )
//                    }
//                }
//            }
//        }
//    }
//}
