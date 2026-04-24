import SwiftUI
import UniformTypeIdentifiers

struct UploadView: View {
    @State private var artworkImage: UIImage? = nil
    @State private var title: String = ""
    @State private var artist: String = ""
    @State private var tags: [String] = []
    @State private var newTag: String = ""
    @State private var audioURL: URL? = nil
    
    @State private var showImagePicker = false
    @State private var showAudioPicker = false
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 20) {
                    // Artwork
                    Button(action: { showImagePicker = true }) {
                        if let image = artworkImage {
                            Image(uiImage: image)
                                .resizable()
                                .scaledToFill()
                                .frame(width: 150, height: 150)
                                .clipped()
                                .cornerRadius(12)
                        } else {
                            ZStack {
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(Color.purple.opacity(0.9))
                                    .frame(width: 150, height: 150)
                                Text("Upload Artwork")
                                    .bold()
                                    .foregroundColor(.white)
                            }
                        }
                    }
                    
                    // Title
                    TextField("Song Title", text: $title)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .padding(.horizontal)
                    
                    // Artist / Producer
                    TextField("Artist / Producer", text: $artist)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .padding(.horizontal)
                    
                    // Tags
                    VStack(alignment: .leading) {
                        Text("")
                            .font(.headline)
                        
                        HStack {
                            TextField("Add tag", text: $newTag)
                                .textFieldStyle(RoundedBorderTextFieldStyle())
                            Button("Add") {
                                guard !newTag.isEmpty else { return }
                                tags.append(newTag)
                                newTag = ""
                            }
                            .bold()
                            .frame(maxWidth: 35)
                            .padding(.horizontal)
                            .padding(7)
                            .background(Color.purple)
                            .foregroundColor(.white)
                            .cornerRadius(5)
                        }
                        
                        WrapView(items: tags) { tag in
                            HStack {
                                Text(tag)
                                Button(action: {
                                    tags.removeAll { $0 == tag }
                                }) {
                                    Image(systemName: "xmark.circle.fill")
                                        .foregroundColor(.purple)
                                }
                            }
                            .padding(8)
                            .background(Color.purple.opacity(0.2))
                            .cornerRadius(8)
                        }
                    }
                    .padding(.horizontal)
                    
                    // Audio Upload
                    Button(action: { showAudioPicker = true }) {
                        HStack {
                            Image(systemName: "music.note")
                            Text(audioURL == nil ? "Upload Audio File" : "Audio Selected")
                        }
                        .bold()
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(audioURL == nil ? Color.red.opacity(0.7) : Color.green.opacity(0.7))
                        .background(audioURL == nil ? Color.red.opacity(0.7) : Color.green.opacity(0.7))
                        .foregroundColor(.white)
                        .cornerRadius(10)
                    }
                    .padding(.horizontal)
                    
                    // Submit
                    Button(action: uploadSong) {
                        Text("Upload Song")
                            .bold()
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.purple)
                            .foregroundColor(.white)
                            .cornerRadius(10)
                    }
                    .padding(.horizontal)
                }
                .padding(.top)
            }
            .navigationTitle("Upload Audio to Music Beats")
            .navigationBarTitleDisplayMode(.inline)
        }
        .sheet(isPresented: $showImagePicker) {
            ImagePicker(image: $artworkImage)
        }
        .fileImporter(
            isPresented: $showAudioPicker,
            allowedContentTypes: [.audio],
            allowsMultipleSelection: false
        ) { result in
            switch result {
            case .success(let urls):
                audioURL = urls.first
            case .failure(let error):
                print("Audio selection error: \(error)")
            }
        }
    }
    
    func uploadSong() {
        print("Uploading song...")
        print("Title: \(title)")
        print("Artist: \(artist)")
        print("Tags: \(tags)")
        print("Audio URL: \(String(describing: audioURL))")
    }
}


// MARK: - Wrap View for Tags
struct WrapView<Data: RandomAccessCollection, Content: View>: View where Data.Element: Hashable, Data.Index == Int {
    let items: Data
    let content: (Data.Element) -> Content

    // 3 flexible columns to ensure wrapping after 3 items per row
    private let columns: [GridItem] = Array(repeating: GridItem(.flexible(), spacing: 8, alignment: .top), count: 3)

    init(items: Data, @ViewBuilder content: @escaping (Data.Element) -> Content) {
        self.items = items
        self.content = content
    }

    var body: some View {
        LazyVGrid(columns: columns, alignment: .leading, spacing: 8) {
            ForEach(0..<items.count, id: \ .self) { index in
                content(items[index])
            }
        }
    }
}

// MARK: - UIKit Image Picker
struct ImagePicker: UIViewControllerRepresentable {
    @Binding var image: UIImage?
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    func makeUIViewController(context: Context) -> UIImagePickerController {
        let picker = UIImagePickerController()
        picker.delegate = context.coordinator
        return picker
    }
    
    func updateUIViewController(_ uiViewController: UIImagePickerController, context: Context) {}
    
    class Coordinator: NSObject, UINavigationControllerDelegate, UIImagePickerControllerDelegate {
        let parent: ImagePicker
        
        init(_ parent: ImagePicker) {
            self.parent = parent
        }
        
        func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
            if let uiImage = info[.originalImage] as? UIImage {
                parent.image = uiImage
            }
            picker.dismiss(animated: true)
        }
    }
}
#Preview {
    UploadView()
        .preferredColorScheme(.dark)
}
