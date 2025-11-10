import SwiftUI
import AppTrackingTransparency
import Airbridge

struct MainView: View {
    @State private var deviceID: String = "Device ID will be shown here"
    @State private var showCopiedAlert = false

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Your Airbridge Device ID")) {
                    HStack {
                        Text(deviceID)
                            .font(.system(size: 14, design: .monospaced))
                            .lineLimit(1)
                            .truncationMode(.middle)
                        Spacer()
                        Button(action: copyDeviceID) { Image(systemName: "doc.on.doc") }
                    }
                }

                Section(header: Text("Standard Event")) {
                    Button("SEND ORDER COMPLETE", action: sendOrderCompleteEvent)
                }
                
                Section(header: Text("Custom Event")) {
                    Button("SEND CUSTOM EVENT", action: sendCustomEvent)
                }
            }
            .navigationTitle("EXAMPLE")
            .onAppear {
                requestATT()
                
                Airbridge.fetchDeviceUUID(
                    onSuccess: { fetchedID in
                        // UI 상태 업데이트는 메인 스레드에서 수행해야 합니다.
                        DispatchQueue.main.async {
                            self.deviceID = fetchedID
                        }
                    },
                    onFailure: { error in
                        DispatchQueue.main.async {
                            print("❌ Failed to fetch Device ID in MainView: \(error.localizedDescription)")
                            self.deviceID = "Error fetching ID"
                        }
                    }
                )
            }
            .alert("Copied to clipboard!", isPresented: $showCopiedAlert) {}
        }
    }
    
    /// 가이드에 따라 ATT 권한을 요청합니다.
    private func requestATT() {
        if #available(iOS 14, *) {
            ATTrackingManager.requestTrackingAuthorization { status in
                print("ATT Status: \(status.rawValue)")
            }
        }
    }

    private func copyDeviceID() {
        UIPasteboard.general.string = self.deviceID
        self.showCopiedAlert = true
    }

    /// 'Order Complete' 표준 이벤트를 전송합니다.
    private func sendOrderCompleteEvent() {
        let attributes: [String: Any] = [
            AirbridgeAttribute.VALUE: 12.50,
            AirbridgeAttribute.CURRENCY: "USD",
            AirbridgeAttribute.TRANSACTION_ID: "trx_12345"
        ]
        Airbridge.trackEvent(
            category: AirbridgeCategory.ORDER_COMPLETED,
            semanticAttributes: attributes
        )
        print("✅ Standard Event 'Order Complete' sent.")
    }

    /// 'your_custom_event' 커스텀 이벤트를 전송합니다.
    private func sendCustomEvent() {
        let customAttrs = ["source": "sample_app_button"]
        Airbridge.trackEvent(
            category: "your_custom_event",
            semanticAttributes: [:],
            customAttributes: customAttrs
        )
        print("✅ Custom Event 'your_custom_event' sent.")
    }
}

struct MainView_Previews: PreviewProvider {
    static var previews: some View {
        MainView()
    }
}

