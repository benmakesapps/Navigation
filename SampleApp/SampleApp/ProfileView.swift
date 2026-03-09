import Navigation
import SwiftUI

struct ProfileView: View {
    @Environment(StackManager<AppDestination>.self) private var nav
    @Environment(SheetManager<AppDestination>.self) private var sheet

    var body: some View {
        VStack(spacing: 24) {
            Image(systemName: "person.circle.fill")
                .font(.system(size: 80))
                .foregroundStyle(Color.accentColor)

            Text("Jane Doe")
                .font(.title)

            Text("jane@example.com")
                .font(.subheadline)
                .foregroundStyle(.secondary)

            Divider()

            VStack(spacing: 12) {
                Button("View Favorite Topic") {
                    let favorite = Item(
                        id: 99,
                        title: "SwiftUI",
                        subtitle: "Jane's favorite topic",
                        icon: "swift"
                    )
                    nav.push(.detail(item: favorite))
                }
                .buttonStyle(.borderedProminent)

                Button("Dismiss") {
                    sheet.dismiss()
                }
                .buttonStyle(.bordered)
            }
        }
        .padding()
        .navigationTitle("Profile")
    }
}
