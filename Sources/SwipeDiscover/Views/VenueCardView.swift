import SwiftUI

struct VenueCardView: View {
    let venue: Venue
    let dragOffset: CGSize
    let isTopCard: Bool

    private var rotation: Double {
        Double(dragOffset.width) / 20.0
    }

    private var likeOpacity: Double {
        guard isTopCard else { return 0 }
        return min(1.0, max(0, Double(dragOffset.width) / 80.0))
    }

    private var nopeOpacity: Double {
        guard isTopCard else { return 0 }
        return min(1.0, max(0, Double(-dragOffset.width) / 80.0))
    }

    var body: some View {
        ZStack(alignment: .topLeading) {
            // Card background
            RoundedRectangle(cornerRadius: 20)
                .fill(Color(.systemBackground))
                .shadow(color: .black.opacity(0.15), radius: 12, x: 0, y: 6)

            VStack(alignment: .leading, spacing: 0) {
                // Image area with gradient overlay
                ZStack(alignment: .bottomLeading) {
                    RoundedRectangle(cornerRadius: 20)
                        .fill(
                            LinearGradient(
                                colors: cardGradient(for: venue),
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(height: 280)

                    // Decorative pattern
                    Image(systemName: cardIcon(for: venue))
                        .font(.system(size: 80, weight: .ultraLight))
                        .foregroundStyle(.white.opacity(0.15))
                        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
                        .offset(x: 40, y: -30)

                    // Gradient overlay
                    LinearGradient(
                        colors: [.clear, .black.opacity(0.5)],
                        startPoint: .center,
                        endPoint: .bottom
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 20))

                    // Bottom info overlay
                    VStack(alignment: .leading, spacing: 4) {
                        HStack {
                            Text(venue.name)
                                .font(.system(size: 26, weight: .bold))
                                .foregroundStyle(.white)
                            Spacer()
                            Text(venue.price)
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundStyle(.white)
                                .padding(.horizontal, 10)
                                .padding(.vertical, 4)
                                .background(.white.opacity(0.25))
                                .clipShape(Capsule())
                        }

                        HStack(spacing: 4) {
                            Image(systemName: "star.fill")
                                .font(.system(size: 12))
                                .foregroundStyle(Color(hex: "#fbbf24"))
                            Text(String(format: "%.1f", venue.rating))
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundStyle(.white)
                        }
                    }
                    .padding(20)
                }

                // Tags
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        ForEach(venue.tags, id: \.self) { tag in
                            Text(tag)
                                .font(.system(size: 12, weight: .medium))
                                .foregroundStyle(Color(hex: "#6366f1"))
                                .padding(.horizontal, 12)
                                .padding(.vertical, 6)
                                .background(Color(hex: "#6366f1").opacity(0.1))
                                .clipShape(Capsule())
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 16)
                    .padding(.bottom, 4)
                }

                // Description
                Text(venue.description)
                    .font(.system(size: 14))
                    .foregroundStyle(.secondary)
                    .lineLimit(3)
                    .padding(.horizontal, 20)
                    .padding(.top, 12)
                    .padding(.bottom, 20)
            }

            // LIKE stamp
            if isTopCard {
                VStack {
                    HStack {
                        Text("LIKE")
                            .font(.system(size: 36, weight: .black))
                            .foregroundStyle(Color(hex: "#6366f1"))
                            .padding(.horizontal, 16)
                            .padding(.vertical, 8)
                            .overlay(
                                RoundedRectangle(cornerRadius: 8)
                                    .stroke(Color(hex: "#6366f1"), lineWidth: 4)
                            )
                            .rotationEffect(.degrees(-15))
                            .opacity(likeOpacity)
                            .padding(.top, 40)
                            .padding(.leading, 20)

                        Spacer()

                        Text("NOPE")
                            .font(.system(size: 36, weight: .black))
                            .foregroundStyle(Color(hex: "#f97316"))
                            .padding(.horizontal, 16)
                            .padding(.vertical, 8)
                            .overlay(
                                RoundedRectangle(cornerRadius: 8)
                                    .stroke(Color(hex: "#f97316"), lineWidth: 4)
                            )
                            .rotationEffect(.degrees(15))
                            .opacity(nopeOpacity)
                            .padding(.top, 40)
                            .padding(.trailing, 20)
                    }
                    Spacer()
                }
            }
        }
        .rotationEffect(.degrees(isTopCard ? rotation : 0))
        .offset(x: isTopCard ? dragOffset.width : 0, y: isTopCard ? dragOffset.height * 0.3 : 0)
    }

    private func cardGradient(for venue: Venue) -> [Color] {
        let gradients: [[Color]] = [
            [Color(hex: "#1e1b4b"), Color(hex: "#312e81")],
            [Color(hex: "#1c1917"), Color(hex: "#44403c")],
            [Color(hex: "#0c4a6e"), Color(hex: "#075985")],
            [Color(hex: "#14532d"), Color(hex: "#166534")],
            [Color(hex: "#4a1d96"), Color(hex: "#6d28d9")],
            [Color(hex: "#7c2d12"), Color(hex: "#9a3412")]
        ]
        let index = abs(venue.name.hashValue) % gradients.count
        return gradients[index]
    }

    private func cardIcon(for venue: Venue) -> String {
        let tags = venue.tags.map { $0.lowercased() }
        if tags.contains("bar") { return "wineglass" }
        if tags.contains("indian") { return "flame" }
        if tags.contains("gothic") || tags.contains("historic") { return "building.columns" }
        if tags.contains("cocktails") { return "wineglass.fill" }
        return "fork.knife"
    }
}

#Preview {
    VenueCardView(
        venue: Venue.sampleVenues[0],
        dragOffset: .zero,
        isTopCard: true
    )
    .padding()
}
