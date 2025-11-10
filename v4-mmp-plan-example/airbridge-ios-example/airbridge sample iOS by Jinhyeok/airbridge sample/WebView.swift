// WebView.swift
import SwiftUI
import WebKit // WebKit 프레임워크를 import 합니다.

struct WebView: UIViewRepresentable {
    // TODO: 스펙 문서에 명시된 Web SDK 샘플 페이지 URL로 변경해야 합니다.
    private let urlString = "https://YOUR_WEB_SDK_SAMPLE_PAGE_URL"

    // SwiftUI View를 UIKit의 WKWebView로 변환합니다.
    func makeUIView(context: Context) -> WKWebView {
        guard let url = URL(string: self.urlString) else {
            return WKWebView()
        }
        
        // 웹과 통신하기 위한 설정을 추가합니다.
        let configuration = WKWebViewConfiguration()
        let userContentController = WKUserContentController()
        
        // "Airbridge"라는 이름으로 웹에서 보내는 메시지를 받도록 Coordinator를 등록합니다.
        userContentController.add(context.coordinator, name: "Airbridge")
        configuration.userContentController = userContentController
        
        let webView = WKWebView(frame: .zero, configuration: configuration)
        webView.load(URLRequest(url: url))
        return webView
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {}
    
    // 네이티브와 웹뷰 사이의 통신을 담당할 Coordinator를 생성합니다.
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    // WKScriptMessageHandler 프로토콜을 따르는 Coordinator 클래스
    class Coordinator: NSObject, WKScriptMessageHandler {
        var parent: WebView

        init(_ parent: WebView) {
            self.parent = parent
        }

        // 웹 페이지에서 `window.webkit.messageHandlers.Airbridge.postMessage(...)`를
        // 호출하면 이 함수가 실행됩니다.
        func userContentController(_ userContentController: WKUserContentController, didReceive message: WKScriptMessage) {
            print("✅ Message received from WebView: \(message.body)")
            
            // TODO: 수신한 데이터를 파싱하여 Airbridge.trackEvent()로 전달하는 로직을 구현합니다.
        }
    }
}//
//  WebView.swift
//  airbridge sample
//
//  Created by ab180 on 10/20/25.
//

