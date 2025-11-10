import SwiftUI

struct DeeplinkView: View {
    @Environment(\.dismiss) var dismiss
    // FIX: deviceID 프로퍼티를 완전히 제거합니다.
    // let deviceID: String
    let originalURL: String
    let processedURL: String

    var body: some View {
        Form {
            // FIX: Device ID를 표시하던 섹션을 완전히 제거합니다.
            /*
            Section(header: Text("Your Airbridge Device ID")) {
                Text(deviceID)
                    .font(.system(.footnote, design: .monospaced))
                    .lineLimit(1)
                    .truncationMode(.middle)
            }
            */
            Section(header: Text("Original URL (from OS)")) {
                Text(originalURL)
                    .font(.system(.footnote, design: .monospaced))
            }
            
            Section(header: Text("Processed URL (by Airbridge)")) {
                Text(processedURL)
                    .font(.system(.footnote, design: .monospaced))
            }
        }
        .navigationTitle("DEEPLINK PAGE")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button("Close") {
                    dismiss()
                }
            }
        }
    }
}

struct DeeplinkView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView {
            DeeplinkView(
                // deviceID: "a1b2c3d4-e5f6-7890-1234-567890abcdef",
                originalURL: "airbridge-sample://product/123?tracking_token=...",
                processedURL: "airbridge-sample://product/123"
            )
        }
    }
}

