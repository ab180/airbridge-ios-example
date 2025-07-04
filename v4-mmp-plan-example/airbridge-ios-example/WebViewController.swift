import UIKit
import WebKit
import Airbridge

/// A view controller that demonstrates hybrid app integration with Airbridge SDK.
/// This implementation shows how to:
/// - Configure a web view for tracking events
/// - Set up communication between web content and native app
/// - Monitor events through the Airbridge dashboard's real-time logs
class WebViewController: UIViewController {
    @IBOutlet weak var webView: WKWebView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
                
        // Load the example web page for testing event tracking.
        // Note: Replace with your application's URL in production.
        let url = URL(string: "https://ab180.github.io/airbridge-web-example/?app=exabr")!
        let request = URLRequest(url: url)

        webView.backgroundColor = .clear
        webView.load(request)
        
        let controller = webView.configuration.userContentController
        
        // Configure the Airbridge web interface to relay events from web to native.
        // Note: The current webToken is for demonstration purposes only.
        // Important: Use your application's webToken (different from appToken) in production.
        Airbridge.setWebInterface(controller: controller, webToken: "caf7b7cede124b8fb7c0e7eff887c2cb")
    }
}
