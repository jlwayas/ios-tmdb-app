import XCTest
@testable import Domain

final class SearchMoviesUseCaseTests: XCTestCase {

    func test_execute_withEmptyQuery_returnsEmptyWithoutCallingRepository() async throws {
        let (sut, repository) = makeSUT()

        let result = try await sut.execute(query: "   ")

        XCTAssertEqual(result, [])
        XCTAssertEqual(repository.searchCallCount, 0)
    }

    func test_execute_withValidQuery_asksRepositoryToSearch() async throws {
        let (sut, repository) = makeSUT()
        let expectedMovie = Movie(id: 1, title: "Inception", overview: "", posterPath: nil, releaseDate: nil, voteAverage: 8.8)
        repository.stubbedResult = [expectedMovie]

        let result = try await sut.execute(query: "inception")

        XCTAssertEqual(result, [expectedMovie])
        XCTAssertEqual(repository.searchCallCount, 1)
    }

    // MARK: - Helpers

    private func makeSUT() -> (sut: SearchMoviesUseCase, repository: MovieRepositorySpy) {
        let repository = MovieRepositorySpy()
        let sut = SearchMoviesUseCase(repository: repository)
        return (sut, repository)
    }

    private final class MovieRepositorySpy: MovieRepository {
        var searchCallCount = 0
        var stubbedResult: [Movie] = []

        func fetchPopular() async throws -> [Movie] { [] }

        func search(query: String) async throws -> [Movie] {
            searchCallCount += 1
            return stubbedResult
        }

        func detail(id: Int) async throws -> Movie {
            fatalError("not needed for this test")
        }
    }
}
