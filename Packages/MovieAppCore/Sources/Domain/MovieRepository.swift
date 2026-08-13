import Foundation

public enum RepositoryError: Error, Equatable {
    case network
    case notFound
    case decoding
}

public protocol MovieRepository {
    func fetchPopular() async throws -> [Movie]
    func search(query: String) async throws -> [Movie]
    func detail(id: Int) async throws -> Movie
}
