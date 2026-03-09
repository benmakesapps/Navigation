import Navigation
import SwiftUI

struct HomeView: View {
    @Environment(StackManager<AppDestination>.self) private var nav
    @Environment(SheetManager<AppDestination>.self) private var sheet

    private let items: [Item] = [
        Item(id: 1, title: "SwiftUI", subtitle: "Declarative UI framework", icon: "swift"),
        Item(id: 2, title: "Combine", subtitle: "Reactive programming", icon: "arrow.triangle.merge"),
        Item(id: 3, title: "Observation", subtitle: "Modern state management", icon: "eye"),
        Item(id: 4, title: "Swift Concurrency", subtitle: "Structured concurrency", icon: "bolt.horizontal"),
        Item(id: 5, title: "Navigation", subtitle: "This package!", icon: "arrow.triangle.turn.up.right.diamond"),
    ]

    var body: some View {
        List(items) { item in
            Button {
                nav.push(.detail(item: item))
            } label: {
                Label {
                    VStack(alignment: .leading) {
                        Text(item.title)
                            .font(.headline)
                        Text(item.subtitle)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                } icon: {
                    Image(systemName: item.icon)
                        .foregroundStyle(Color.accentColor)
                        .frame(width: 28)
                }
            }
        }
        .navigationTitle("Navigation Demo")
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Button {
                    sheet.show(.profile)
                } label: {
                    Image(systemName: "person.circle")
                }
            }
        }
    }
}
