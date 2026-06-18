import SwiftUI

@main
struct SwipeDiscoverApp: App {
    @State private var viewModel = AppViewModel()

    var body: some Scene {
        WindowGroup {
            RootView()
                .environment(viewModel)
                .preferredColorScheme(viewModel.isDarkMode ? .dark : .light)
        }
    }
}

struct RootView: View {
    @Environment(AppViewModel.self) private var viewModel

    var body: some View {
        if viewModel.isAuthenticated {
            ContentView()
        } else {
            LandingView()
        }
    }
}
