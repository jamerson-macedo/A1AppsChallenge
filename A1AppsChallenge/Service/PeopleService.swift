//
//  PeopleResponse.swift
//  A1AppsChallenge
//
//  Created by Jamerson Macedo on 19/09/25.
//
import Foundation

final class PeopleService {
    static let shared = PeopleService()
    private init() {}

    func load() async throws -> [Person] {
        guard let url = URL(string: "https://core-apis.a1apps.co/ios/interview-details") else {
            throw URLError(.badURL)
        }

        let (data, response) = try await URLSession.shared.data(from: url)
        guard let http = response as? HTTPURLResponse, (200..<300).contains(http.statusCode) else {
            throw URLError(.badServerResponse)
        }

        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .useDefaultKeys

        let result = try decoder.decode(PeopleResponse.self, from: data)
        return result.data
    }
}
