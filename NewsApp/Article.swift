//
//  Untitled.swift
//  NewsApp
//
//  Created by Hala Zyod on 25/09/2025.
//
import Foundation
struct Article: Decodable{
    let title: String
    let descriptions: String?
    let urlToImage: String?
    let author: String?
    let source: Source
}
