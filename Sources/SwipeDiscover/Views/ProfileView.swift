import SwiftUI

struct ProfileView: View {
    @Environment(AppViewModel.self) private var viewModel
    @State private var showSignOutAlert = false
    @State private var showSettingsSheet = false
    @State private var distancePreference: Double = 5
    @State private var pricePreference: Double = 2
    @State private var ratingPreference: Double = 3.5

    private let accentIndigo = Color(hex: "#6366f1")
    private let accentOrange = Color(hex: "#f97316")

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    // Avatar section
                    avatarSection

                    // Stats section
                    statsSection

                    // Preferences section
                    preferencesSection

                    // Menu section
                    menuSection

                    Spacer(minLength: 40)
                }
                .padding(.top, 24)
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Profile")
            .navigationBarTitleDisplayMode(.inline)
            .sheet(isPresented: $showSettingsSheet) {
                SettingsView()
            }
            .alert("Sign Out", isPresented: $showSignOutAlert) {
                Button("Sign Out", role: .destructive) {
                    viewModel.signOut()
                }
                Button("Cancel", role: .cancel) {}
            } message: {
                Text("Are you sure you want to sign out? Your saved venues will be cleared.")
            }
        }
    }

    private var avatarSection: some View {
        VStack(spacing: 12) {
            ZStack {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [accentIndigo, Color(hex: "#8b5cf6")],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 90, height: 90)
                    .shadow(color: accentIndigo.opacity(0.35), radius: 12, x: 0, y: 6)

                Text("D")
                    .font(.system(size: 38, weight: .bold))
                    .foregroundStyle(.white)
            }

            Text("Demo User")
                .font(.system(size: 22, weight: .bold))

            Text("Edinburgh Explorer")
                .font(.system(size: 14))
                .foregroundStyle(.secondary)

            HStack(spacing: 6) {
                Image(systemName: "mappin.circle.fill")
                    .font(.system(size: 13))
                    .foregroundStyle(accentIndigo)
                Text("Edinburgh, Scotland")
                    .font(.system(size: 13))
                    .foregroundStyle(.secondary)
            }
        }
        .padding(.horizontal, 20)
    }

    private var statsSection: some View {
        HStack(spacing: 0) {
            StatCell(value: "\(viewModel.totalSwipes)", label: "Total Swipes", icon: "hand.draw", color: accentIndigo)
            Divider().frame(height: 50)
            StatCell(value: "\(viewModel.likedCount)", label: "Liked", icon: "heart.fill", color: .pink)
            Divider().frame(height: 50)
            StatCell(value: "\(viewModel.categoriesExplored)", label: "Categories", icon: "square.grid.2x2", color: accentOrange)
        }
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .shadow(color: .black.opacity(0.06), radius: 8, x: 0, y: 4)
        .padding(.horizontal, 20)
    }

    private var preferencesSection: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("Preferences")
                .font(.system(size: 13, weight: .semibold))
                .foregroundStyle(.secondary)
                .padding(.horizontal, 20)
                .padding(.bottom, 8)

            VStack(spacing: 0) {
                PreferenceSliderRow(
                    label: "Max Distance",
                    value: $distancePreference,
                    range: 1...20,
                    step: 1,
                    displayValue: "\(Int(distancePreference)) km",
                    icon: "location.circle",
                    color: accentIndigo
                )

                Divider().padding(.leading, 20)

                PreferenceSliderRow(
                    label: "Price Range",
                    value: $pricePreference,
                    range: 1...4,
                    step: 1,
                    displayValue: String(repeating: "£", count: Int(pricePreference)),
                    icon: "sterlingsign.circle",
                    color: Color(hex: "#22c55e")
                )

                Divider().padding(.leading, 20)

                PreferenceSliderRow(
                    label: "Min Rating",
                    value: $ratingPreference,
                    range: 1...5,
                    step: 0.5,
                    displayValue: String(format: "%.1f★", ratingPreference),
                    icon: "star.circle",
                    color: Color(hex: "#fbbf24")
                )
            }
            .background(Color(.systemBackground))
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .shadow(color: .black.opacity(0.06), radius: 8, x: 0, y: 4)
            .padding(.horizontal, 20)
        }
    }

    private var menuSection: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("Account")
                .font(.system(size: 13, weight: .semibold))
                .foregroundStyle(.secondary)
                .padding(.horizontal, 20)
                .padding(.bottom, 8)

            VStack(spacing: 0) {
                MenuRow(
                    icon: "shield.checkerboard",
                    label: "Admin Panel",
                    color: Color(hex: "#8b5cf6"),
                    badge: "DEV"
                ) {}

                Divider().padding(.leading, 56)

                MenuRow(
                    icon: "gearshape.fill",
                    label: "Settings",
                    color: Color(.secondaryLabel)
                ) {
                    showSettingsSheet = true
                }

                Divider().padding(.leading, 56)

                MenuRow(
                    icon: "rectangle.portrait.and.arrow.right",
                    label: "Sign Out",
                    color: .red,
                    isDestructive: true
                ) {
                    showSignOutAlert = true
                }
            }
            .background(Color(.systemBackground))
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .shadow(color: .black.opacity(0.06), radius: 8, x: 0, y: 4)
            .padding(.horizontal, 20)
        }
    }
}

struct StatCell: View {
    let value: String
    let label: String
    let icon: String
    let color: Color

    var body: some View {
        VStack(spacing: 6) {
            Image(systemName: icon)
                .font(.system(size: 18))
                .foregroundStyle(color)
            Text(value)
                .font(.system(size: 22, weight: .bold))
            Text(label)
                .font(.system(size: 11))
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 16)
    }
}

struct PreferenceSliderRow: View {
    let label: String
    @Binding var value: Double
    let range: ClosedRange<Double>
    let step: Double
    let displayValue: String
    let icon: String
    let color: Color

    var body: some View {
        VStack(spacing: 8) {
            HStack {
                Image(systemName: icon)
                    .font(.system(size: 16))
                    .foregroundStyle(color)
                    .frame(width: 24)
                Text(label)
                    .font(.system(size: 15))
                Spacer()
                Text(displayValue)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(color)
            }

            Slider(value: $value, in: range, step: step)
                .tint(color)
                .padding(.leading, 36)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
    }
}

struct MenuRow: View {
    let icon: String
    let label: String
    let color: Color
    var badge: String? = nil
    var isDestructive: Bool = false
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 16) {
                ZStack {
                    RoundedRectangle(cornerRadius: 8)
                        .fill(color.opacity(isDestructive ? 0.12 : 0.12))
                        .frame(width: 36, height: 36)
                    Image(systemName: icon)
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundStyle(color)
                }

                Text(label)
                    .font(.system(size: 16))
                    .foregroundStyle(isDestructive ? .red : .primary)

                Spacer()

                if let badge = badge {
                    Text(badge)
                        .font(.system(size: 10, weight: .bold))
                        .foregroundStyle(.white)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 3)
                        .background(Color(hex: "#8b5cf6"))
                        .clipShape(Capsule())
                }

                Image(systemName: "chevron.right")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(Color(.tertiaryLabel))
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 14)
        }
    }
}

#Preview {
    ProfileView()
        .environment(AppViewModel())
}
