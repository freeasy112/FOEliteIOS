//
//  ContentView.swift
//  FOEliteIOS
//
//  Created by Marius Müller on 04.02.26.
//

import SwiftUI

struct InfoView: View {
    private let topics: [Topic] = [
        Topic(
            title: "Versicherungen",
            subtitle: "Absicherung, die wirklich passt.",
            imageURL: URL(string: "https://foelite-finance.com/wp-content/uploads/2025/03/Versicherungen-1.webp")!,
            linkURL: AppLinks.themenUrl
        ),
        Topic(
            title: "ETFs & Sparpläne",
            subtitle: "Struktur statt Bauchgefühl.",
            imageURL: URL(string: "https://foelite-finance.com/wp-content/uploads/2025/03/ETFs-und-Aktien.webp")!,
            linkURL: AppLinks.themenUrl
        ),
        Topic(
            title: "Kapitalanlagen",
            subtitle: "Chancen nutzen. Risiken verstehen.",
            imageURL: URL(string: "https://foelite-finance.com/wp-content/uploads/2025/03/Kapitalanlagen.webp")!,
            linkURL: AppLinks.themenUrl
        ),
        Topic(
            title: "Immobilien",
            subtitle: "Planung, Finanzierung, Umsetzung.",
            imageURL: URL(string: "https://foelite-finance.com/wp-content/uploads/2025/03/Immobilien.webp")!,
            linkURL: AppLinks.themenUrl
        ),
        Topic(
            title: "Vertragsprüfung",
            subtitle: "Lücken finden. Kosten senken.",
            imageURL: URL(string: "https://foelite-finance.com/wp-content/uploads/2025/03/Vertragspruefung.webp")!,
            linkURL: AppLinks.themenUrl
        ),
        Topic(
            title: "Finanzierungen",
            subtitle: "Klarheit vor Unterschrift.",
            imageURL: URL(string: "https://foelite-finance.com/wp-content/uploads/2025/03/Finanzierungen.webp")!,
            linkURL: AppLinks.themenUrl
        )
    ]

    var body: some View {
        ZStack {
            AppBackground()

            ScrollView {
                VStack(alignment: .leading, spacing: 14) {

                    headerCard
                    leistungenCard
                    countersRow
                    topicsSection
                    reviewsSection
                    contactSection
                    beratungsansatzSection
                    companySection

                    // Support Quick Action
                    GlassCard {
                        HStack(spacing: 12) {
                            Image(systemName: "message.fill")
                                .font(.title3)
                                .foregroundStyle(.secondary)

                            VStack(alignment: .leading, spacing: 2) {
                                Text("Support per WhatsApp")
                                    .font(.headline)
                                Text("Schnelle Hilfe – direkt im Chat.")
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                            }

                            Spacer()

                            Button("Öffnen") {
                                LinkOpener.openWhatsAppSupport()
                            }
                            .buttonStyle(.borderedProminent)
                        }
                    }
                    .padding(.top, 6)
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 14)
            }
        }
    }

    // MARK: - Sections

    private var headerCard: some View {
        GlassCard {
            VStack(alignment: .leading, spacing: 12) {
                HStack(alignment: .center, spacing: 12) {
                    RemoteImage(url: AppLinks.logo, aspect: .fit)
                        .frame(width: 56, height: 56)
                        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                        .overlay(
                            RoundedRectangle(cornerRadius: 14, style: .continuous)
                                .stroke(.white.opacity(0.18), lineWidth: 1)
                        )

                    VStack(alignment: .leading, spacing: 3) {
                        Text("FOElite")
                            .font(.headline)
                        Text("Optimiere deine Gegenwart, für die Ziele deiner Zukunft")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                }

                Divider().opacity(0.6)

                BulletList(items: [
                    "Realistische Zukunftsplanung",
                    "Der richtige Ansprechpartner",
                    "Zufriedene Kunden",
                    "Langfristige Unterstützung"
                ])
            }
        }
    }

    private var leistungenCard: some View {
        GlassCard {
            VStack(alignment: .leading, spacing: 12) {
                Text("Leistungen")
                    .font(.headline)

                BulletList(items: [
                    "Ganzheitliche Beratung und Abdeckung im gesamten Finanzbereich",
                    "Professionelle Aufklärung der Marktsituation",
                    "Langfristige Betreuung und Unterstützung",
                    "Individuelle Lösung für jede Kundensituation"
                ])

                HStack(spacing: 10) {
                    Button("Mehr erfahren") {
                        LinkOpener.open(AppLinks.themenUrl)
                    }
                    .buttonStyle(.bordered)

                    Button("Kontakt aufnehmen") {
                        LinkOpener.open(AppLinks.kontaktUrl)
                    }
                    .buttonStyle(.borderedProminent)
                }

                RemoteImage(url: AppLinks.leistungenImage, aspect: .fill)
                    .frame(height: 170)
                    .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
                    .overlay(
                        RoundedRectangle(cornerRadius: 18, style: .continuous)
                            .stroke(.white.opacity(0.14), lineWidth: 1)
                    )
                    .padding(.top, 4)
            }
        }
    }

    private var countersRow: some View {
        HStack(spacing: 12) {
            CounterCard(value: "30+", label: "aktive Businesspartner")
            CounterCard(value: "500+", label: "Optimierte Kundensituationen")
            CounterCard(value: "7", label: "Partnerfirmen")
        }
    }

    private var topicsSection: some View {
        GlassCard {
            VStack(alignment: .leading, spacing: 10) {
                HStack {
                    Text("Themengebiete")
                        .font(.headline)
                    Spacer()
                    Button("Alle ansehen") {
                        LinkOpener.open(AppLinks.themenUrl)
                    }
                    .buttonStyle(.borderless)
                }

                VStack(spacing: 10) {
                    ForEach(topics) { topic in
                        TopicRow(topic: topic) {
                            LinkOpener.open(topic.linkURL)
                        }
                    }
                }
                .padding(.top, 6)

                Button("Alle Themen ansehen") {
                    LinkOpener.open(AppLinks.themenUrl)
                }
                .buttonStyle(.borderedProminent)
                .padding(.top, 6)
            }
        }
    }

    private var reviewsSection: some View {
        GlassCard {
            VStack(alignment: .leading, spacing: 10) {
                Text("Bewertungen")
                    .font(.headline)

                Text("★★★★★")
                    .font(.title3)
                    .kerning(1.2)

                Text("Transparenz zählt. Schau dir echte Bewertungen an und entscheide auf Basis von Fakten – nicht Marketing-Noise.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                HStack(spacing: 10) {
                    Button("Google") {
                        LinkOpener.open(AppLinks.googleReviews)
                    }
                    .buttonStyle(.bordered)

                    Button("Trustpilot") {
                        LinkOpener.open(AppLinks.trustpilot)
                    }
                    .buttonStyle(.bordered)
                }

                Text("Danke für dein Vertrauen.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .padding(.top, 2)
            }
        }
    }

    private var contactSection: some View {
        GlassCard {
            VStack(alignment: .leading, spacing: 10) {
                Text("Kontakt")
                    .font(.headline)

                ContactRow(icon: "phone.fill", title: "Telefon", value: "+49 1525 7647390") {
                    LinkOpener.open(AppLinks.tel)
                }

                ContactRow(icon: "envelope.fill", title: "E-Mail", value: "info@foelite.de") {
                    LinkOpener.open(AppLinks.mail)
                }

                ContactRow(icon: "globe", title: "Website", value: AppLinks.websiteDisplay) {
                    LinkOpener.open(URL(string: "https://\(AppLinks.websiteDisplay)")!)
                }

                ContactRow(icon: "mappin.and.ellipse", title: "Adresse", value: AppLinks.addressLine) {
                    let query = AppLinks.addressLine.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? ""
                    if let maps = URL(string: "http://maps.apple.com/?q=\(query)") {
                        LinkOpener.open(maps)
                    }
                }

                Button("Kontakt aufnehmen") {
                    LinkOpener.open(AppLinks.kontaktUrl)
                }
                .buttonStyle(.borderedProminent)
                .padding(.top, 6)
            }
        }
    }

    private var beratungsansatzSection: some View {
        GlassCard {
            VStack(alignment: .leading, spacing: 12) {
                Text("Unser Beratungsansatz")
                    .font(.headline)

                Text("Kurz gesagt: Struktur, Klarheit, Verantwortung. Keine Show. Wir bauen mit dir einen Plan, den du verstehst – und den du durchziehst.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                RemoteImage(url: AppLinks.beratungsansatzImage, aspect: .fill)
                    .frame(height: 180)
                    .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
                    .overlay(
                        RoundedRectangle(cornerRadius: 18, style: .continuous)
                            .stroke(.white.opacity(0.14), lineWidth: 1)
                    )
            }
        }
    }

    private var companySection: some View {
        GlassCard {
            VStack(alignment: .leading, spacing: 10) {
                Text("Unser Unternehmen")
                    .font(.headline)

                Text("FOElite steht für saubere Prozesse und langfristige Begleitung. Wenn du nur einen schnellen Abschluss willst, bist du hier falsch. Wenn du Ergebnisse willst: richtig.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
        }
    }
}

// MARK: - Components

private struct BulletList: View {
    let items: [String]

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            ForEach(items, id: \.self) { item in
                HStack(alignment: .top, spacing: 10) {
                    Image(systemName: "checkmark.seal.fill")
                        .foregroundStyle(.secondary)
                        .padding(.top, 1)
                    Text(item)
                        .font(.subheadline)
                        .foregroundStyle(.primary)
                }
            }
        }
    }
}

private struct CounterCard: View {
    let value: String
    let label: String

    var body: some View {
        GlassCard(cornerRadius: 20, padding: 14) {
            VStack(alignment: .leading, spacing: 6) {
                Text(value)
                    .font(.title3.weight(.semibold))
                Text(label)
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)
                    .minimumScaleFactor(0.85)
            }
        }
        .frame(maxWidth: .infinity)
    }
}

private struct TopicRow: View {
    let topic: Topic
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            HStack(spacing: 12) {
                RemoteImage(url: topic.imageURL, aspect: .fill)
                    .frame(width: 56, height: 44)
                    .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                    .overlay(
                        RoundedRectangle(cornerRadius: 12, style: .continuous)
                            .stroke(.white.opacity(0.14), lineWidth: 1)
                    )

                VStack(alignment: .leading, spacing: 2) {
                    Text(topic.title)
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(.primary)
                    Text(topic.subtitle)
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                        .lineLimit(1)
                }

                Spacer()

                Image(systemName: "chevron.right")
                    .font(.footnote.weight(.semibold))
                    .foregroundStyle(.secondary)
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .padding(12)
        .background {
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(.ultraThinMaterial)
                .overlay(
                    RoundedRectangle(cornerRadius: 16, style: .continuous)
                        .stroke(.white.opacity(0.10), lineWidth: 1)
                )
        }
    }
}

private struct ContactRow: View {
    let icon: String
    let title: String
    let value: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 12) {
                Image(systemName: icon)
                    .frame(width: 22)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 2) {
                    Text(title)
                        .font(.footnote.weight(.semibold))
                        .foregroundStyle(.secondary)
                    Text(value)
                        .font(.subheadline)
                        .foregroundStyle(.primary)
                }

                Spacer()

                Image(systemName: "arrow.up.right.square")
                    .foregroundStyle(.secondary)
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .padding(.vertical, 6)
    }
}

#Preview {
    NavigationStack {
        InfoView()
            .navigationTitle("FOElite")
    }
}
