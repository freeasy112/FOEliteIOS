//
//  ContentView.swift
//  FOEliteIOS
//
//  Created by Marius Müller on 04.02.26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            NavigationStack {
                InfoView()
                    .navigationTitle("FOElite")
                    .navigationBarTitleDisplayMode(.large)
            }
            .tabItem {
                Label("Info", systemImage: "sparkles")
            }

            NavigationStack {
                PlaceholderView()
                    .navigationTitle("Portal")
                    .navigationBarTitleDisplayMode(.large)
            }
            .tabItem {
                Label("Portal", systemImage: "lock.shield")
            }
        }
    }
}

private struct PlaceholderView: View {
    var body: some View {
        ZStack {
            AppBackground()
            GlassCard {
                VStack(alignment: .leading, spacing: 10) {
                    Text("Noch nicht gebaut.")
                        .font(.headline)
                    Text("Tab 2 ist absichtlich ein Platzhalter. Kein Müll-Feature reinwerfen, bevor Info perfekt sitzt.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
            }
            .padding()
        }
    }
}
