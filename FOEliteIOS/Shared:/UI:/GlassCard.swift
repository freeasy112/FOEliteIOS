//
//  ContentView.swift
//  FOEliteIOS
//
//  Created by Marius Müller on 04.02.26.
//

import SwiftUI

struct GlassCard<Content: View>: View {
    var cornerRadius: CGFloat = 24
    var padding: CGFloat = 16
    @ViewBuilder var content: Content

    var body: some View {
        content
            .padding(padding)
            .background {
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .fill(.ultraThinMaterial)
                    .overlay(
                        RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                            .stroke(.white.opacity(0.14), lineWidth: 1)
                    )
                    .shadow(color: .black.opacity(0.10), radius: 18, x: 0, y: 10)
            }
    }
}

struct AppBackground: View {
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(.systemBackground),
                    Color(.secondarySystemBackground)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            // Subtile “Glass”-Blobs (leicht, nicht übertreiben)
            Circle()
                .fill(.thinMaterial)
                .frame(width: 260, height: 260)
                .blur(radius: 14)
                .opacity(0.65)
                .offset(x: -120, y: -240)

            Circle()
                .fill(.ultraThinMaterial)
                .frame(width: 320, height: 320)
                .blur(radius: 18)
                .opacity(0.55)
                .offset(x: 160, y: 240)
        }
    }
}

