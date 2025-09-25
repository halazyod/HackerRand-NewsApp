//
//  NewsServicing.swift
//  NewsApp
//
//  Created by Hala Zyod on 25/09/2025.
//
import Foundation
protocol NewsServicing{
    func fetchHeadlines(completion: @escaping (Result<[Article], Error>) -> Void)
}
