//
//  NewsListViewModel.swift
//  NewsApp
//
//  Created by Hala Zyod on 25/09/2025.
//
import Foundation
import UIKit
final class NewsListViewModel {
    private let service : NewsServicing
    private(set) var items: [Article] = []
    
    init(service: NewsServicing = NewsService()){ self.service = service}
    
    func fetch(completion: @escaping(Result<Void, Error>) -> Void){
        service.fetchHeadlines{ [weak self] result in
            DispatchQueue.main.async {
            switch result{
                case .success(let articles):
                self?.items = articles
                completion(.success(()))
                case .failure(let e):
                completion(.failure(e))
            }
            }
        }
    }
    
    func cellVM(at row: Int) -> ArticleCellViewModel{ ArticleCellViewModel(items[row]) }
    var count: Int {items.count}
    func articles(at row: Int) -> Article {items[row] }
}
