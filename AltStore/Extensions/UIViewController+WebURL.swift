//
//  UIViewController+WebURL.swift
//  SideStore
//
//  Created by Magesh K on 26/08/26.
//  Copyright © 2026 SideStore. All rights reserved.
//

@preconcurrency import UIKit
import SafariServices

public extension UIViewController {
    func openWebURL(_ url: URL, preferredTintColor: UIColor? = nil, animated: Bool = true, completion: (() -> Void)? = nil) {
        let webVC = self.makeWebViewController(for: url, preferredTintColor: preferredTintColor)
        self.present(webVC, animated: animated, completion: completion)
    }

    func makeWebViewController(for url: URL, preferredTintColor: UIColor? = nil) -> UIViewController {
        let safariViewController = SFSafariViewController(url: url)
        if let preferredTintColor {
            safariViewController.preferredControlTintColor = preferredTintColor
        }
        return safariViewController
    }
}
