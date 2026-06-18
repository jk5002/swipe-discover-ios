import Foundation

struct Venue: Identifiable, Equatable {
    let id: UUID
    let name: String
    let tags: [String]
    let rating: Double
    let price: String
    let description: String
    var category: VenueCategory

    init(id: UUID = UUID(), name: String, tags: [String], rating: Double, price: String, description: String) {
        self.id = id
        self.name = name
        self.tags = tags
        self.rating = rating
        self.price = price
        self.description = description
        self.category = VenueCategory.from(tags: tags)
    }
}

enum VenueCategory: String, CaseIterable {
    case all = "All"
    case restaurants = "Restaurants"
    case bars = "Bars"
    case cafes = "Cafés"
    case activities = "Activities"

    static func from(tags: [String]) -> VenueCategory {
        let lower = tags.map { $0.lowercased() }
        if lower.contains("bar") { return .bars }
        if lower.contains("restaurant") || lower.contains("dining") || lower.contains("fine dining") { return .restaurants }
        if lower.contains("café") || lower.contains("cafe") || lower.contains("brunch") { return .cafes }
        return .restaurants
    }
}

extension Venue {
    static let sampleVenues: [Venue] = [
        Venue(
            name: "The Witchery",
            tags: ["Fine Dining", "Scottish", "Gothic", "Historic"],
            rating: 4.0,
            price: "£££",
            description: "A gothic, candlelit restaurant in the shadow of Edinburgh Castle. Known for dramatic decor and exceptional Scottish cuisine."
        ),
        Venue(
            name: "Café Royal",
            tags: ["Bar", "Scottish", "Victorian"],
            rating: 4.3,
            price: "££",
            description: "A stunning Victorian bar and bistro featuring ornate tilework, stained glass, and classic Scottish fare in a landmark setting."
        ),
        Venue(
            name: "The Dome",
            tags: ["Restaurant", "Cocktails", "Landmark"],
            rating: 4.2,
            price: "£££",
            description: "Set in a magnificent former bank with a grand domed ceiling. Serving seasonal menus and expertly crafted cocktails."
        ),
        Venue(
            name: "Dishoom",
            tags: ["Indian", "Brunch", "Cocktails"],
            rating: 4.6,
            price: "££",
            description: "Inspired by the Irani cafés of old Bombay. Famous for their legendary bacon naan roll and black daal."
        ),
        Venue(
            name: "The Lookout",
            tags: ["Restaurant", "Scottish", "Views"],
            rating: 4.4,
            price: "£££",
            description: "Perched atop Calton Hill with panoramic Edinburgh views. Contemporary Scottish cuisine using locally foraged ingredients."
        ),
        Venue(
            name: "Timberyard",
            tags: ["Restaurant", "Scottish", "Craft Cocktails"],
            rating: 4.5,
            price: "£££",
            description: "A family-run restaurant in a converted timber and iron warehouse. Seasonal, foraged, and preserved produce shine here."
        )
    ]
}
