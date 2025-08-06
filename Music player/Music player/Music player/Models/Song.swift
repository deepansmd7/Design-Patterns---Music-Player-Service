import Foundation

struct Song: Identifiable, Equatable {
    let id: String
    let title: String
    let artist: String
    let duration: TimeInterval
    let url: URL
}
