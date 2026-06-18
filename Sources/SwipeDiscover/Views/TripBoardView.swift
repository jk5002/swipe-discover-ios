import SwiftUI

struct TripBoardView: View {
    @Environment(AppViewModel.self) private var viewModel
    @State private var selectedCategory: VenueCategory = .all

    private let columns = [
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12)
    ]

    private let accentIndigo = Color(hex: "#6366f1")

    var filteredVenues: [Venue] {
        switch selectedCategory {
        case .all:
            return viewModel.savedVenues
        default:
            return viewModel.savedVenues.filter { $0.category == selectedCategory }
        }
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Header
                headerView

                // Filter pills
                filterPillsView

                // Content
                if viewModel.savedVenues.isEmpty {
                    emptyStateView
                } else if filteredVenues.isEmpty {
                    emptyFilterView
                } else {
                    venueGridView
                }
            }
            .background(Color(.systemGroupedBackground))
        }
    }

    private var headerView: some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text("My Trip Board")
                    .font(.system(size: 28, weight: .bold))
                Text("\(viewModel.savedVenues.count) saved venue\(viewModel.savedVenues.count == 1 ? "" : "s")")
                    .font(.system(size: 13))
                    .foregroundStyle(.secondary)
            }
            Spacer()
            ZStack {
                Circle()
                    .fill(accentIndigo)
                    .frame(width: 36, height: 36)
                Text("\(viewModel.savedVenues.count)")
                    .font(.system(size: 15, weight: .bold))
                    .foregroundStyle(.white)
            }
        }
        .padding(.horizontal, 20)
        .padding(.top, 16)
        .padding(.bottom, 12)
        .background(Color(.systemBackground))
        .shadow(color: .black.opacity(0.05), radius: 4, x: 0, y: 2)
    }

    private var filterPillsView: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 10) {
                ForEach(VenueCategory.allCases, id: \.self) { category in
                    Button {
                        withAnimation(.easeInOut(duration: 0.2)) {
                            selectedCategory = category
                        }
                    } label: {
                        Text(category.rawValue)
                            .font(.system(size: 14, weight: .medium))
                            .foregroundStyle(selectedCategory == category ? .white : accentIndigo)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 8)
                            .background(
                                selectedCategory == category
                                    ? accentIndigo
                                    : accentIndigo.opacity(0.1)
                            )
                            .clipShape(Capsule())
                    }
                }
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 12)
        }
        .background(Color(.systemBackground))
    }

    private var venueGridView: some View {
        ScrollView {
            LazyVGrid(columns: columns, spacing: 12) {
                ForEach(filteredVenues) { venue in
                    SavedVenueCardView(venue: venue) {
                        withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                            viewModel.removeSaved(venue: venue)
                        }
                    }
                }
            }
            .padding(16)
        }
    }

    private var emptyStateView: some View {
        VStack(spacing: 20) {
            Spacer()
            Image(systemName: "briefcase")
                .font(.system(size: 60, weight: .light))
                .foregroundStyle(accentIndigo.opacity(0.4))

            Text("Your trip board is empty")
                .font(.system(size: 22, weight: .bold))

            Text("Swipe right on venues you love to add them here.")
                .font(.system(size: 15))
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 40)
            Spacer()
        }
    }

    private var emptyFilterView: some View {
        VStack(spacing: 16) {
            Spacer()
            Image(systemName: "line.3.horizontal.decrease.circle")
                .font(.system(size: 50, weight: .light))
                .foregroundStyle(.secondary.opacity(0.5))

            Text("No \(selectedCategory.rawValue) saved yet")
                .font(.system(size: 18, weight: .semibold))
                .foregroundStyle(.secondary)
            Spacer()
        }
    }
}

struct SavedVenueCardView: View {
    let venue: Venue
    let onRemove: () -> Void

    private let accentIndigo = Color(hex: "#6366f1")

    private var cardGradient: [Color] {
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

    var body: some View {
        ZStack(alignment: .topTrailing) {
            VStack(alignment: .leading, spacing: 0) {
                // Image placeholder
                ZStack {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(
                            LinearGradient(
                                colors: cardGradient,
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(height: 110)

                    VStack(spacing: 4) {
                        Text(venue.price)
                            .font(.system(size: 20, weight: .bold))
                            .foregroundStyle(.white)
                        HStack(spacing: 3) {
                            Image(systemName: "star.fill")
                                .font(.system(size: 11))
                                .foregroundStyle(Color(hex: "#fbbf24"))
                            Text(String(format: "%.1f", venue.rating))
                                .font(.system(size: 12, weight: .semibold))
                                .foregroundStyle(.white)
                        }
                    }
                }

                VStack(alignment: .leading, spacing: 4) {
                    Text(venue.name)
                        .font(.system(size: 13, weight: .bold))
                        .lineLimit(1)
                        .foregroundStyle(.primary)

                    Text(venue.tags.prefix(2).joined(separator: " · "))
                        .font(.system(size: 11))
                        .foregroundStyle(.secondary)
                        .lineLimit(1)
                }
                .padding(.horizontal, 10)
                .padding(.vertical, 10)
            }
            .background(Color(.systemBackground))
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .shadow(color: .black.opacity(0.08), radius: 6, x: 0, y: 3)

            // Remove button
            Button(action: onRemove) {
                Image(systemName: "xmark.circle.fill")
                    .font(.system(size: 22))
                    .foregroundStyle(.white)
                    .background(Color(.systemBackground).clipShape(Circle()))
                    .shadow(color: .black.opacity(0.2), radius: 4, x: 0, y: 2)
            }
            .offset(x: 6, y: -6)
        }
    }
}

#Preview {
    TripBoardView()
        .environment({
            let vm = AppViewModel()
            vm.savedVenues = Venue.sampleVenues
            return vm
        }())
}
