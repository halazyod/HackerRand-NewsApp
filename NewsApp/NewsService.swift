//
//  NewsService.swift
//  NewsApp
//
//  Created by Hala Zyod on 25/09/2025.
//
import Foundation
final class NewsService: NewsServicing{
    private let session: URLSession
    private let apiKey = "b9bdc5ba68ae463e971ad04bc9a3fa9e"
    private let country = "us"
    
    init(session: URLSession = .shared){ self.session = session}
    
    func fetchHeadlines(completion: @escaping (Result<[Article], any Error>) -> Void) {
    var comps = URLComponents(string: "https://newsapi.org/v2/top-headlines")!
    comps.queryItems = [
        .init(name: "country", value: country),
        .init(name: "apiKey", value: apiKey)
    ]
        
        var request = URLRequest(url: comps.url!)
        request.addValue(apiKey,forHTTPHeaderField: "X-Api-Key")
    session.dataTask(with: request) { data, _, err in
    if let err = err { return completion(.failure(err))}
     guard let data = data else {return completion(.failure(NSError(domain: "", code: -1)))}
      do{
        let decoded = try JSONDecoder().decode(NewaResponse.self, from: data)
        completion(.success(decoded.articles))
      }catch{
        completion(.failure(error))
      }
    }.resume()
    }
}
