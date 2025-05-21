import UIKit
import Airbridge
import AppTrackingTransparency

@UIApplicationMain
class AppDelegate: UIResponder, UIApplicationDelegate {
    var window: UIWindow?
    var observer: NSObject?
    
    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        self.window = UIWindow(frame: UIScreen.main.bounds)
        
        window?.rootViewController = UIStoryboard(name: "Main", bundle: nil).instantiateInitialViewController()
        window?.makeKeyAndVisible()
        
        // Replace your app's token and name with the actual values.
        let option = AirbridgeOptionBuilder(name: "exabr", token: "c3b61a44d8f74811b2f63857cfcd3a7f")
            // Set the tracking authorization timeout in seconds.
            .setAutoDetermineTrackingAuthorizationTimeout(second: 60)
            .build()
        
        // Initialize the Airbridge SDK instance.
        Airbridge.initializeSDK(option: option)
        
        // Request the tracking authorization from the user.
        NotificationCenter.default.addObserver(
            forName: UIApplication.didBecomeActiveNotification,
            object: nil,
            queue: nil
        ) { [weak self] _ in
            if #available(iOS 14, *) {
                ATTrackingManager.requestTrackingAuthorization { _ in }
            }
            if let observer = self?.observer {
                NotificationCenter.default.removeObserver(observer)
            }
        }
    
        return true
    }
    
    // Handle URL scheme deeplinks.
    func application(_ app: UIApplication, open url: URL, options: [UIApplication.OpenURLOptionsKey : Any] = [:]) -> Bool {
        // AirBridge processes the URL scheme deeplink and reports the information
        // through the `handleURLSchemeDeeplink(_: URL)` method.
        Airbridge.trackDeeplink(url: url)
        
        let isAirbridgeDeeplink = Airbridge.handleDeeplink(
            url: url,
            // deeplink onSuccess Handle
            onSuccess: showDeeplinkAlert(url:),
            // deeplink onFailure Handle
            onFailure: { _ in }
        )
        
        return true
    }
    
    // Handle universal links.
    func application(_ application: UIApplication, continue userActivity: NSUserActivity, restorationHandler: @escaping ([UIUserActivityRestoring]?) -> Void) -> Bool {
        // AirBridge processes the universal link and reports the information
        // through the `handle(_: NSUserActivity)` method.
        Airbridge.trackDeeplink(userActivity: userActivity)
        
        let isAirbridgeDeeplink = Airbridge.handleDeeplink(
            userActivity: userActivity,
            // deeplink onSuccess Handle
            onSuccess: showDeeplinkAlert(url:),
            // deeplink onFailure Handle
            onFailure: { _ in }
        )
        
        return true
    }
    
    private func showDeeplinkAlert(url: URL) {
        // This block is executed after the deep link has been processed.
        // Presents an alert dialog with the received deep link URL.
        DispatchQueue.main.async {
            guard let rootViewController = self.window?.rootViewController else { return }
            rootViewController.present(self.deeplinkAlertController(urlString: url.absoluteString), animated: true)
        }
    }
    
    private func deeplinkAlertController(urlString: String?) -> UIAlertController {
        let alertController = UIAlertController(
            title: "Deep Link Received",
            message: urlString ?? "No URL provided",
            preferredStyle: .alert
        )
        
        alertController.addAction(UIAlertAction(title: "OK", style: .default))
        return alertController
    }
}
