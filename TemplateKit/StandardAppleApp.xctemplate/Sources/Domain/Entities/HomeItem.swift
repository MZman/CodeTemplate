import Foundation

struct HomeItem: Identifiable, Equatable {
    let id: UUID
    let title: String
    let createdAt: Date
}
