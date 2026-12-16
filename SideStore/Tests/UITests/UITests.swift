//
//  UITests.swift
//  UITests
//
//  Created by Magesh K on 21/02/25.
//  Copyright © 2025 SideStore. All rights reserved.
//

import XCTest
import Foundation

final class UITests: XCTestCase {
    
    // Handle to the homescreen UI
    private static let springboard_app = XCUIApplication(bundleIdentifier: "com.apple.springboard")
    private static let APP_NAME = "SideStore"
    
    
    override func setUpWithError() throws {
        // ensure the swizzle only happens once
        if !Self.mockIdlingPrivateApiToNoOp {
            let original = class_getInstanceMethod(
                objc_getClass("XCUIApplicationProcess") as? AnyClass,
                // this is the new method signature obtained via reflection
                Selector(("waitForQuiescenceIncludingAnimationsIdle:isPreEvent:"))
            )
            let replaced = class_getInstanceMethod(type(of: self), #selector(Self.replace))
            if let original, let replaced{
                method_exchangeImplementations(original, replaced)
            }
            Self.mockIdlingPrivateApiToNoOp = true
        }
        
        // Put setup code here. This method is called before the invocation of each test method in the class.
        Self.deleteMyApp2()

        // In UI tests it is usually best to stop immediately when a failure occurs.
        continueAfterFailure = false
        
        // In UI tests it’s important to set the initial state - such as interface orientation - required for your tests before they run. The setUp method is a good place to do this.
    }
    
    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
        super.tearDown()
    }
   
    
}

// Helpers
private extension UITests {
    
    
    
    @objc func replace() {
        return
    }
    
    static var mockIdlingPrivateApiToNoOp = false

    
    class func deleteMyApp2() {
        XCUIApplication().terminate()
        dismissSpringboardAlerts()
        
        // Rest of the deletion flow...
        let appIcon = springboard_app.icons[APP_NAME]
        // if it exists keep going immediately else wait for upto 5 sec with polling every 1 sec for existence
        if appIcon.exists || appIcon.waitForExistence(timeout: 5) {
            appIcon.press(forDuration: 1)
            
            do {
                let button = springboard_app.buttons["Remove App"]
                _ = button.exists || button.waitForExistence(timeout: 5)
                button.tap()
                _ = springboard_app.waitForExistence(timeout: 0.5)
            }
            do {
                let button = springboard_app.buttons["Delete App"]
                _ = button.waitForExistence(timeout: 0.5)
                button.tap()
                _ = springboard_app.waitForExistence(timeout: 0.5)
            }
            do {
                let button = springboard_app.buttons["Delete"]
                _ = button.waitForExistence(timeout: 0.5)
                button.tap()
                _ = springboard_app.waitForExistence(timeout: 0.5)
            }

//            // Press home once to make the icons stop wiggling
//            XCUIDevice.shared.press(.home)
        }
    }
    
    
    
    class func dismissSpringboardAlerts() {
        for alert in springboard_app.alerts.allElementsBoundByIndex {
            if alert.exists {
                // If there's a "Cancel" button, tap it; otherwise, tap the first button.
                if alert.buttons["Cancel"].exists {
                    alert.buttons["Cancel"].tap()
                } else if let firstButton = alert.buttons.allElementsBoundByIndex.first {
                    firstButton.tap()
                }
            }
        }
    }
}
