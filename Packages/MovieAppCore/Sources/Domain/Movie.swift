import Foundation

public struct Movie: Equatable, Identifiable {
    public let id: Int
    public let title: String
    public let overview: String
    public let posterPath: String?
    public let releaseDate: Date?
    public let voteAverage: Double

    public init(
        id: Int,
        title: String,
        overview: String,
        posterPath: String?,
        releaseDate: Date?,
        voteAverage: Double
    ) {
        self.id = id
        self.title = title
        self.overview = overview
        self.posterPath = posterPath
        self.releaseDate = releaseDate
        self.voteAverage = voteAverage
    }
}
