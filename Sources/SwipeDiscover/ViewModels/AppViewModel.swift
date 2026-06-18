import SwiftUI
import Observation

@Observable
final class AppViewModel {
    var isAuthenticated: Bool = false
    var savedVenues: [Venue] = []
    var totalSwipes: Int = 0
    var isDarkMode: Bool = false
    var notificationsEnabled: Bool = true
    var eventReminders: Bool = true
    var locationServices: Bool = true
    var analyticsEnabled: Bool = false
    var venueQueue: [Venue] = Venue.sampleVenues

    var likedCount: Int { savedVenues.count }
    var categoriesExplored: Int {
        Set(savedVenues.map { $0.category }).count
    }

    func like(venue: Venue) {
        if !savedVenues.contains(venue) {
            savedVenues.append(venue)
        }
        totalSwipes += 1
        removeFromQueue(venue: venue)
    }

    func nope(venue: Venue) {
        totalSwipes += 1
        removeFromQueue(venue: venue)
    }

    func rewind() {
        guard totalSwipes > 0 else { return }
        totalSwipes -= 1
        if let last = savedVenues.last {
            venueQueue.insert(last, at: 0)
            savedVenues.removeLast()
        } else if venueQueue.count < Venue.sampleVenues.count {
            let queued = Set(venueQueue.map { $0.id })
            if let restored = Venue.sampleVenues.first(where: { !queued.contains($0.id) }) {
                venueQueue.insert(restored, at: 0)
            }
        }
    }

    func removeSaved(venue: Venue) {
        savedVenues.removeAll { $0.id == venue.id }
    }

    func signOut() {
        isAuthenticated = false
        savedVenues = []
        totalSwipes = 0
        venueQueue = Venue.sampleVenues
    }

    func refillQueue() {
        if venueQueue.isEmpty {
            venueQueue = Venue.sampleVenues
        }
    }

    private func removeFromQueue(venue: Venue) {
        venueQueue.removeAll { $0.id == venue.id }
        refillQueue()
    }
}
