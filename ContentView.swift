
import SwiftUI
import UniformTypeIdentifiers

struct ContentView: View {
    @State private var showPicker = false
    @State private var fileName = "لم تختر ملف IPA بعد"
    @State private var fileSize = ""

    var body: some View {
        NavigationStack {
            VStack(spacing: 25) {
                Image(systemName: "shippingbox.fill")
                    .font(.system(size: 65))
                    .foregroundStyle(.blue)

                Text("IPA MASTER")
                    .font(.largeTitle.bold())

                Text(fileName)
                    .font(.headline)

                Text(fileSize)
                    .foregroundStyle(.secondary)

                Button {
                    showPicker = true
                } label: {
                    Label("اختيار ملف IPA",
                          systemImage: "folder")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(.blue)
                        .foregroundStyle(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                }
            }
            .padding()
            .navigationTitle("مدير التطبيقات")
            .fileImporter(
                isPresented: $showPicker,
                allowedContentTypes: [.item],
                allowsMultipleSelection: false
            ) { result in
                if case .success(let urls) = result,
                   let url = urls.first {
                    fileName = url.lastPathComponent
                    fileSize = "تم اختيار الملف"
                }
            }
        }
    }
}
