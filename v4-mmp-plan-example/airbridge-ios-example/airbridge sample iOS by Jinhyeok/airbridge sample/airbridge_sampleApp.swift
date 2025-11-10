import SwiftUI
import Airbridge

@main
struct airbridge_sampleApp: App {

    @State private var deeplinkTarget: DeeplinkTarget?
    @State private var isHandlerRegistered = false

    init() {
        // Airbridge SDK를 초기화합니다. (이 부분은 init에 유지)
        let option = AirbridgeOptionBuilder(
            name: AirbridgeConfig.appName,
            token: AirbridgeConfig.sdkToken
        )
        .setLogLevel(.debug) // 개발 중 SDK 로그를 확인하기 위해 debug 레벨로 설정
        .setAutoDetermineTrackingAuthorizationTimeout(second: 30) // ATT 프롬프트 타임아웃 30초
        .build()

        Airbridge.initializeSDK(option: option)
        
    }

    var body: some Scene {
        WindowGroup {
            MainView()
                .onAppear {
                    // 이 블록이 앱 실행 시 딱 한 번만 실행되도록 보장합니다.
                    if !isHandlerRegistered {
                        isHandlerRegistered = true
                        
                        // .onAppear 내부에서는 @State 변수를 안전하게 변경할 수 있습니다.
                        Airbridge.handleDeferredDeeplink { url in
                            if let url {
                                print("✅ Deferred Deeplink received: \(url.absoluteString)")
                                self.deeplinkTarget = DeeplinkTarget(
                                    originalURL: "N/A (Deferred)",
                                    processedURL: url.absoluteString
                                )
                            }
                        }
                    }
                }
                // 딥링크를 통해 앱이 열릴 때를 감지합니다.
                .onOpenURL { url in
                    print("✅ Deeplink opened with URL: \(url.absoluteString)")
                    
                    // 딥링크 이벤트를 먼저 수집합니다.
                    Airbridge.trackDeeplink(url: url)

                    // Airbridge 딥링크를 처리하고 최종 목적지 URL을 받습니다.
                    _ = Airbridge.handleDeeplink(url: url) { processedURL in
                        self.deeplinkTarget = DeeplinkTarget(
                            originalURL: url.absoluteString,
                            processedURL: processedURL.absoluteString
                        )
                    }
                }
                // deeplinkTarget 상태가 변경되면 DeeplinkView를 모달로 띄웁니다.
                .sheet(item: $deeplinkTarget) { target in
                    NavigationView {
                        DeeplinkView(
                            originalURL: target.originalURL,
                            processedURL: target.processedURL
                        )
                    }
                }
        }
    }
}

// 딥링크 정보를 담을 간단한 구조체입니다.
struct DeeplinkTarget: Identifiable {
    let id = UUID()
    let originalURL: String
    let processedURL: String
}

