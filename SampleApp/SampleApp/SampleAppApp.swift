import Navigation
import SwiftUI

@main
struct SampleAppApp: App {
    private let router = AppRouter()

    var body: some Scene {
        WindowGroup {
            Stack(router: router) {
                HomeView()
            }
            .sheetStack(router: router)
        }
    }
}
