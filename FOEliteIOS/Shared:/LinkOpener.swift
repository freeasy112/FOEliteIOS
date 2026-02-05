//
//  ContentView.swift
//  FOEliteIOS
//
//  Created by Marius Müller on 04.02.26.
//

import UIKit

enum LinkOpener {
    /// Öffnet eine URL sauber über UIApplication (mit Success-Callback)
    static func open(_ url: URL) {
        UIApplication.shared.open(url, options: [:], completionHandler: nil)
    }

    /// WhatsApp zuerst via Scheme, sonst wa.me Fallback
    static func openWhatsAppSupport() {
        UIApplication.shared.open(AppLinks.supportWaScheme, options: [:]) { success in
            if !success {
                UIApplication.shared.open(AppLinks.supportWaWeb, options: [:], completionHandler: nil)
            }
        }
    }
}
