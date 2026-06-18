import SwiftUI

struct DiscoverView: View {
    @Environment(AppViewModel.self) private var viewModel
    @State private var dragOffset: CGSize = .zero
    @State private var isDragging: Bool = false
    @State private var showLocationPicker: Bool = false

    private let swipeThreshold: CGFloat = 100

    private let accentIndigo = Color(hex: "#6366f1")
    private let accentOrange = Color(hex: "#f97316")
    private let accentSlate = Color(hex: "#94a3b8")

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Header
                headerView

                // Card stack
                ZStack {
                    if viewModel.venueQueue.isEmpty {
                        emptyStateView
                    } else {
                        cardStackView
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .padding(.horizontal, 20)

                // Action buttons
                if !viewModel.venueQueue.isEmpty {
                    actionButtons
                        .padding(.bottom, 24)
                        .padding(.top, 8)
                }
            }
            .background(Color(.systemGroupedBackground))
        }
    }

    private var headerView: some View {
        VStack(spacing: 4) {
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text("Discover")
                        .font(.system(size: 28, weight: .bold))

                    Text("Edinburgh · Festival Fringe 2026")
                        .font(.system(size: 13))
                        .foregroundStyle(.secondary)
                }

                Spacer()

                // Edinburgh dropdown chip
                Button {
                    showLocationPicker.toggle()
                } label: {
                    HStack(spacing: 6) {
                        Image(systemName: "mappin.circle.fill")
                            .font(.system(size: 14))
                            .foregroundStyle(accentIndigo)
                        Text("Edinburgh")
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundStyle(accentIndigo)
                        Image(systemName: "chevron.down")
                            .font(.system(size: 11, weight: .semibold))
                            .foregroundStyle(accentIndigo)
                    }
                    .padding(.horizontal, 14)
                    .padding(.vertical, 8)
                    .background(accentIndigo.opacity(0.1))
                    .clipShape(Capsule())
                }
                .confirmationDialog("Select Location", isPresented: $showLocationPicker) {
                    Button("Edinburgh") {}
                    Button("Cancel", role: .cancel) {}
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 16)
            .padding(.bottom, 12)
        }
        .background(Color(.systemBackground))
        .shadow(color: .black.opacity(0.05), radius: 4, x: 0, y: 2)
    }

    private var cardStackView: some View {
        ZStack {
            // Background cards (stacked effect)
            ForEach(Array(viewModel.venueQueue.prefix(3).enumerated().reversed()), id: \.element.id) { index, venue in
                if index > 0 {
                    VenueCardView(venue: venue, dragOffset: .zero, isTopCard: false)
                        .scaleEffect(1.0 - CGFloat(index) * 0.04)
                        .offset(y: CGFloat(index) * 12)
                        .opacity(index == 1 ? 0.9 : 0.75)
                }
            }

            // Top card
            if let topVenue = viewModel.venueQueue.first {
                VenueCardView(venue: topVenue, dragOffset: dragOffset, isTopCard: true)
                    .gesture(
                        DragGesture()
                            .onChanged { value in
                                dragOffset = value.translation
                                isDragging = true
                            }
                            .onEnded { value in
                                handleSwipeEnd(value: value, venue: topVenue)
                            }
                    )
                    .animation(.interactiveSpring(), value: dragOffset)
            }
        }
        .padding(.top, 16)
        .padding(.bottom, 8)
    }

    private var emptyStateView: some View {
        VStack(spacing: 20) {
            Image(systemName: "safari")
                .font(.system(size: 60, weight: .light))
                .foregroundStyle(accentIndigo.opacity(0.4))

            Text("You've seen all venues!")
                .font(.system(size: 22, weight: .bold))

            Text("Pull down to refresh and discover more Edinburgh gems.")
                .font(.system(size: 15))
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 40)

            Button {
                viewModel.venueQueue = Venue.sampleVenues
            } label: {
                Label("Start Over", systemImage: "arrow.clockwise")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundStyle(.white)
                    .padding(.horizontal, 32)
                    .padding(.vertical, 14)
                    .background(accentIndigo)
                    .clipShape(Capsule())
            }
        }
        .padding()
    }

    private var actionButtons: some View {
        HStack(spacing: 24) {
            // Rewind
            Button {
                withAnimation(.spring(response: 0.4, dampingFraction: 0.7)) {
                    viewModel.rewind()
                }
            } label: {
                Image(systemName: "arrow.uturn.backward")
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundStyle(accentSlate)
                    .frame(width: 52, height: 52)
                    .background(Color(.systemBackground))
                    .clipShape(Circle())
                    .shadow(color: .black.opacity(0.1), radius: 6, x: 0, y: 3)
            }

            // Nope
            Button {
                if let venue = viewModel.venueQueue.first {
                    animateSwipe(direction: -1, venue: venue) {
                        viewModel.nope(venue: venue)
                    }
                }
            } label: {
                Image(systemName: "xmark")
                    .font(.system(size: 28, weight: .bold))
                    .foregroundStyle(.white)
                    .frame(width: 70, height: 70)
                    .background(accentOrange)
                    .clipShape(Circle())
                    .shadow(color: accentOrange.opacity(0.4), radius: 8, x: 0, y: 4)
            }

            // Like
            Button {
                if let venue = viewModel.venueQueue.first {
                    animateSwipe(direction: 1, venue: venue) {
                        viewModel.like(venue: venue)
                    }
                }
            } label: {
                Image(systemName: "heart.fill")
                    .font(.system(size: 28, weight: .bold))
                    .foregroundStyle(.white)
                    .frame(width: 70, height: 70)
                    .background(accentIndigo)
                    .clipShape(Circle())
                    .shadow(color: accentIndigo.opacity(0.4), radius: 8, x: 0, y: 4)
            }

            // More info
            Button {
            } label: {
                Image(systemName: "info.circle")
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundStyle(accentSlate)
                    .frame(width: 52, height: 52)
                    .background(Color(.systemBackground))
                    .clipShape(Circle())
                    .shadow(color: .black.opacity(0.1), radius: 6, x: 0, y: 3)
            }
        }
    }

    private func handleSwipeEnd(value: DragGesture.Value, venue: Venue) {
        let width = value.translation.width
        isDragging = false

        if width > swipeThreshold {
            animateSwipe(direction: 1, venue: venue) {
                viewModel.like(venue: venue)
            }
        } else if width < -swipeThreshold {
            animateSwipe(direction: -1, venue: venue) {
                viewModel.nope(venue: venue)
            }
        } else {
            withAnimation(.spring(response: 0.4, dampingFraction: 0.7)) {
                dragOffset = .zero
            }
        }
    }

    private func animateSwipe(direction: CGFloat, venue: Venue, completion: @escaping () -> Void) {
        withAnimation(.easeOut(duration: 0.3)) {
            dragOffset = CGSize(width: direction * 500, height: 60)
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
            completion()
            dragOffset = .zero
        }
    }
}

#Preview {
    DiscoverView()
        .environment(AppViewModel())
}
