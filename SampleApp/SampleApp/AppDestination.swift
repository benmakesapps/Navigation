import Navigation

enum AppDestination: Destination {
    case detail(item: Item)
    case profile

    var id: Self { self }
}

struct Item: Hashable, Identifiable {
    let id: Int
    let title: String
    let subtitle: String
    let icon: String
}
