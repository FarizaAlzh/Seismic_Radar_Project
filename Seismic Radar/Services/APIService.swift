//
//  APIService.swift
//  Seismic Radar
//
//  Created by Фариза on 16.12.2026.
//

import Foundation

// MARK: - error

enum APIError: Error {
    case badURL
    case noData
}

// MARK: - APIService

final class APIService {
    
    static let shared = APIService()
    
    private let baseURL = "https://earthquake.usgs.gov/fdsnws/event/1/query"
    private let limit = 50
    
    private init() {}
    
// MARK: - make URL
    
    private func makeURL(filter: QuakeFilter) -> URL? {
        let startDate = Date().addingTimeInterval(-filter.period.timeInterval)
        let startTime = ISO8601DateFormatter().string(from: startDate)
        
        var queryItems = [
            URLQueryItem(name: "format", value: "geojson"),
            URLQueryItem(name: "starttime", value: startTime),
            URLQueryItem(name: "minmagnitude", value: String(filter.minMagnitude)),
            URLQueryItem(name: "orderby", value: filter.sortOrder.apiValue),
            URLQueryItem(name: "limit", value: String(limit))
        ]
        
        if filter.reviewedOnly {
            queryItems.append(URLQueryItem(name: "reviewstatus", value: "reviewed"))
        }
        
        var components = URLComponents(string: baseURL)
        components?.queryItems = queryItems
        return components?.url
    }
    
// MARK: - fetch

    func fetchEarthquakes(filter: QuakeFilter, completion: @escaping (Result<[Earthquake], Error>) -> Void) {
        guard let url = makeURL(filter: filter) else {
            completion(.failure(APIError.badURL))
            return
        }

        URLSession.shared.dataTask(with: url) { data, _, error in
            let result = self.parse(data: data, error: error)
            DispatchQueue.main.async {
                completion(result)
            }
        }.resume()
    }
    
// MARK: - parsing

    private func parse(data: Data?, error: Error?) -> Result<[Earthquake], Error> {
        if let error = error {
            return .failure(error)
        }

        guard let data = data else {
            return .failure(APIError.noData)
        }

        do {
            let response = try JSONDecoder().decode(QuakeResponse.self, from: data)
            return .success(response.features)
        } catch {
            return .failure(error)
        }
    }
}

