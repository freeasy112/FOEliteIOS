//
//  ContentView.swift
//  FOEliteIOS
//
//  Created by Marius Müller on 04.02.26.
//

import Foundation

enum AppLinks {
    static let themenUrl = URL(string: "https://foelite-finance.com/themengebiete/")!
    static let kontaktUrl = URL(string: "https://foelite-funnel.com/finance/")!
    static let supportWaWeb = URL(string: "https://wa.me/4915118135023")!

    // Optional WhatsApp Deep Link (Telefonnummer international ohne +)
    static let supportWaScheme = URL(string: "whatsapp://send?phone=4915118135023")!

    static let googleReviews = URL(string: "https://g.co/kgs/sMgwHwP")!
    static let trustpilot = URL(string: "https://de.trustpilot.com/review/foelite-finance.com")!

    static let tel = URL(string: "tel:+4915257647390")!
    static let mail = URL(string: "mailto:info@foelite.de")!

    static let logo = URL(string: "http://foelite.de/wp-content/uploads/2025/12/Logo-2028-1-scaled.webp")!
    static let leistungenImage = URL(string: "https://foelite.de/wp-content/uploads/2025/08/xrt1.png")!
    static let beratungsansatzImage = URL(string: "https://i0.wp.com/foelite.de/wp-content/uploads/2025/10/finanzprofi-powermeeting-2025-Portrait-vor-Grau-92-scaled.webp?resize=768%2C512&ssl=1")!

    static let addressLine = "Graflinger Straße 29, 94469 Deggendorf"
    static let websiteDisplay = "foelite.de"
}
