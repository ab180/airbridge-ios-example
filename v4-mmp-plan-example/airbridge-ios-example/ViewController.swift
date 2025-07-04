import UIKit
import Airbridge

class ViewController: UIViewController {
    @IBOutlet weak var trackEventButton: UIButton!
    @IBOutlet weak var navigateToWebViewButton: UIButton!
    
    @IBOutlet weak var reportAlertLabel: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        reportAlertLabel.alpha = 0
        trackEventButton.addTarget(nil, action: #selector(trackEvent), for: .touchUpInside)
    }

    @objc func trackEvent() {
        // MARK: - Product View Event Tracking Example
        
        // Create dictionaries to track specific in-app events for product views.
        // Each dictionary represents product details including ID, name, price, and other attributes.
        
        // First product: Lipstick details
        let lipstick: [String: Any] = [
            AirbridgeAttribute.PRODUCT_ID: "lipstick_red",
            AirbridgeAttribute.PRODUCT_NAME: "Lipstick - Ruby Red",
            AirbridgeAttribute.PRODUCT_QUANTITY: 1,
            AirbridgeAttribute.PRODUCT_CURRENCY: "USD",
            AirbridgeAttribute.PRODUCT_PRICE: 12.99,
            AirbridgeAttribute.PRODUCT_POSITION: 0
        ]
        
        // Second product: Foundation details
        let foundation: [String: Any] = [
            AirbridgeAttribute.PRODUCT_ID: "foundation_light",
            AirbridgeAttribute.PRODUCT_NAME: "Foundation - Light Shade",
            AirbridgeAttribute.PRODUCT_QUANTITY: 1,
            AirbridgeAttribute.PRODUCT_CURRENCY: "USD",
            AirbridgeAttribute.PRODUCT_PRICE: 24.99,
            AirbridgeAttribute.PRODUCT_POSITION: 1
        ]
        
        // Track the product view event
        Airbridge.trackEvent(
            // Specify the event category as product view
            category: AirbridgeCategory.PRODUCT_VIEWED,
            // Add semantic attributes for the event
            semanticAttributes: [
                // Include the array of product dictionaries
                AirbridgeAttribute.PRODUCTS: [lipstick, foundation]
            ]
        )
        
        presentAlertLabel()
    }
    
    /// Displays a temporary alert label to confirm the event tracking.
    /// The label appears for 1 second with a fade in/out animation.
    private func presentAlertLabel() {
        UIView.animate(withDuration: 0.1) {
            self.reportAlertLabel.alpha = 1
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
            UIView.animate(withDuration: 0.1) {
                self.reportAlertLabel.alpha = 0
            }
        }
    }
}
