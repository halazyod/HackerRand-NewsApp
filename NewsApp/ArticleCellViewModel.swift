//
//  ArticleCellViewModel.swift
//  NewsApp
//
//  Created by Hala Zyod on 25/09/2025.
//
import Foundation
struct ArticleCellViewModel {
    let title: String
    let source: String
    let imageURL : URL?
    
    init(_ articles: Article){
        title = articles.title
        source = articles.source.name
        imageURL = URL(string: articles.urlToImage ?? "")
    }
}
