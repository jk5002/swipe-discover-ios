import SwiftUI
import AuthenticationServices

struct LandingView: View {
    @Environment(AppViewModel.self) private var viewModel
    @Environment(\.colorScheme) private var colorScheme

    private let accentIndigo = Color(hex: "#6366f1")

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color(hex: "#0f0f1a"), Color(hex: "#1a1a2e"), Color(hex: "#16213e")],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 0) {
                Spacer()

                // App icon
                ZStack {
                    Circle()
                        .fill(
                            LinearGradient(
                                colors: [accentIndigo, Color(hex: "#8b5cf6")],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: 96, height: 96)
                        .shadow(color: accentIndigo.opacity(0.5), radius: 20, x: 0, y: 8)

                    Image(systemName: "safari")
                        .font(.system(size: 44, weight: .medium))
                        .foregroundStyle(.white)
                }
                .padding(.bottom, 24)

                // Title
                Text("Swipe Discover")
                    .font(.system(size: 36, weight: .bold, design: .rounded))
                    .foregroundStyle(.white)
                    .padding(.bottom, 12)

                // Beta badge
                HStack(spacing: 6) {
                    Circle()
                        .fill(Color(hex: "#22c55e"))
                        .frame(width: 8, height: 8)
                    Text("Beta · Edinburgh Fringe 2026")
                        .font(.system(size: 13, weight: .medium))
                        .foregroundStyle(Color(hex: "#94a3b8"))
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .background(Color.white.opacity(0.08))
                .clipShape(Capsule())
                .padding(.bottom, 48)

                // Feature rows
                VStack(spacing: 0) {
                    FeatureRow(
                        icon: "hand.draw",
                        iconColor: accentIndigo,
                        title: "Swipe Venues",
                        subtitle: "Like or pass on Edinburgh's best spots"
                    )
                    Divider()
                        .background(Color.white.opacity(0.1))
                        .padding(.leading, 56)

                    FeatureRow(
                        icon: "mappin.and.ellipse",
                        iconColor: Color(hex: "#f97316"),
                        title: "Discover the Fringe",
                        subtitle: "Curated venues for festival season 2026"
                    )
                    Divider()
                        .background(Color.white.opacity(0.1))
                        .padding(.leading, 56)

                    FeatureRow(
                        icon: "briefcase",
                        iconColor: Color(hex: "#22c55e"),
                        title: "Build Your Trip Board",
                        subtitle: "Save favourites and plan your perfect visit"
                    )
                }
                .background(Color.white.opacity(0.05))
                .clipShape(RoundedRectangle(cornerRadius: 16))
                .padding(.horizontal, 24)
                .padding(.bottom, 40)

                // Sign in with Apple
                SignInWithAppleButton(.continue) { request in
                    request.requestedScopes = [.fullName, .email]
                } onCompletion: { result in
                    switch result {
                    case .success:
                        viewModel.isAuthenticated = true
                    case .failure:
                        break
                    }
                }
                .signInWithAppleButtonStyle(colorScheme == .dark ? .white : .black)
                .frame(height: 54)
                .padding(.horizontal, 24)
                .padding(.bottom, 16)

                // Register with email
                Button {
                    viewModel.isAuthenticated = true
                } label: {
                    Text("Register with email")
                        .font(.system(size: 15, weight: .medium))
                        .foregroundStyle(Color(hex: "#94a3b8"))
                        .underline()
                }
                .padding(.bottom, 16)

                Text("By continuing, you agree to our Terms of Service and Privacy Policy")
                    .font(.system(size: 12))
                    .foregroundStyle(Color(hex: "#475569"))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 32)

                Spacer()
            }
        }
    }
}

struct FeatureRow: View {
    let icon: String
    let iconColor: Color
    let title: String
    let subtitle: String

    var body: some View {
        HStack(spacing: 16) {
            ZStack {
                RoundedRectangle(cornerRadius: 10)
                    .fill(iconColor.opacity(0.15))
                    .frame(width: 40, height: 40)
                Image(systemName: icon)
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundStyle(iconColor)
            }

            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundStyle(.white)
                Text(subtitle)
                    .font(.system(size: 13))
                    .foregroundStyle(Color(hex: "#94a3b8"))
            }

            Spacer()
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 14)
    }
}

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3:
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6:
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8:
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}

#Preview {
    LandingView()
        .environment(AppViewModel())
}
