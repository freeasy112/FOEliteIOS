//
//  ContentView.swift
//  FOEliteIOS
//
//  Created by Marius Müller on 04.02.26.
//

import Foundation

struct Topic: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let subtitle: String
    let imageURL: URL
    let linkURL: URL
}
