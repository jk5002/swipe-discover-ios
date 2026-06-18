import SwiftUI

struct ContentView: View {
    @Environment(AppViewModel.self) private var viewModel
    @State private var selectedTab: Tab = .discover

    enum Tab {
        case discover, tripBoard, profile
    }

    private let accentIndigo = Color(hex: "#6366f1")

    var body: some View {
        TabView(selection: $selectedTab) {
            DiscoverView()
                .tabItem {
                    Label("Discover", systemImage: selectedTab == .discover ? "safari.fill" : "safari")
                }
                .tag(Tab.discover)

            TripBoardView()
                .tabItem {
                    Label("Trip Board", systemImage: selectedTab == .tripBoard ? "briefcase.fill" : "briefcase")
                }
                .badge(viewModel.savedVenues.count > 0 ? viewModel.savedVenues.count : 0)
                .tag(Tab.tripBoard)

            ProfileView()
                .tabItem {
                    Label("Profile", systemImage: selectedTab == .profile ? "person.fill" : "person")
                }
                .tag(Tab.profile)
        }
        .tint(accentIndigo)
    }
}

#Preview {
    ContentView()
        .environment(AppViewModel())
}
