import Navigation
import SwiftUI

@MainActor
struct AppRouter: @preconcurrency Router {
    @ViewBuilder
    func view(for destination: AppDestination) -> some View {
        switch destination {
        case .detail(let item):
            DetailView(item: item)
        case .profile:
            ProfileView()
        }
    }
}
