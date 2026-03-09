import Navigation
import SwiftUI

struct DetailView: View {
    @Environment(StackManager<AppDestination>.self) private var nav
    @Environment(SheetManager<AppDestination>.self) private var sheet

    let item: Item

    var body: some View {
        VStack(spacing: 24) {
            Image(systemName: item.icon)
                .font(.system(size: 64))
                .foregroundStyle(Color.accentColor)

            Text(item.subtitle)
                .font(.title3)
                .foregroundStyle(.secondary)

            Divider()

            VStack(spacing: 12) {
                Button("Push Another Detail") {
                    let next = Item(
                        id: item.id + 100,
                        title: "\(item.title) (nested)",
                        subtitle: "Pushed from \(item.title)",
                        icon: "arrow.right.circle"
                    )
                    nav.push(.detail(item: next))
                }
                .buttonStyle(.borderedProminent)

                Button("Pop to Root") {
                    nav.popToRoot()
                }
                .buttonStyle(.bordered)
                .tint(.red)
            }
        }
        .padding()
        .navigationTitle(item.title)
    }
}
