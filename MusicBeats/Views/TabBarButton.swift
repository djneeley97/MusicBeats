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
//            .foregroundColor(selectedTab == title.lowercased() ? .orange : .gray)
//        }
//    }
//}
