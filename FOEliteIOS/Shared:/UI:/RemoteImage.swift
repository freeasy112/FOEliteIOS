//
//  ContentView.swift
//  FOEliteIOS
//
//  Created by Marius Müller on 04.02.26.
//

import SwiftUI

struct RemoteImage: View {
    let url: URL
    var aspect: ContentMode = .fill

    private var isPreview: Bool {
        ProcessInfo.processInfo.environment["XCODE_RUNNING_FOR_PREVIEWS"] == "1"
    }

    var body: some View {
        Group {
            if isPreview {
                Rectangle()
                    .fill(.thinMaterial)
                    .overlay(
                        Image(systemName: "photo")
                            .font(.title2)
                            .foregroundStyle(.secondary)
                    )
            } else {
                AsyncImage(url: url) { phase in
                    switch phase {
                    case .empty:
                        Rectangle().fill(.thinMaterial)
                    case .success(let image):
                        image
                            .resizable()
                            .aspectRatio(contentMode: aspect)
                    case .failure:
                        Rectangle()
                            .fill(.thinMaterial)
                            .overlay(
                                Image(systemName: "exclamationmark.triangle")
                                    .foregroundStyle(.secondary)
                            )
                    @unknown default:
                        Rectangle().fill(.thinMaterial)
                    }
                }
            }
        }
    }
}
