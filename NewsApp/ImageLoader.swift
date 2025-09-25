//
//  ImageLoader.swift
//  NewsApp
//
//  Created by Hala Zyod on 25/09/2025.
//
import Foundation
import UIKit
final class ImageLoader{
    static let shared = ImageLoader()
    private let cache = NSCache<NSString, UIImage>()
    
    func load(_ url: URL?, into imageView: UIImageView){
        imageView.image = nil
        guard let url = url else { return }
        if let img = cache.object(forKey: url.absoluteString as NSString){
            imageView.image = img;
            return
        }
        URLSession.shared.dataTask(with: url) { data, response, error in
            guard let data = data, let img = UIImage(data: data) else { return }
            self.cache.setObject(img, forKey: url.absoluteString as NSString)
            DispatchQueue.main.async {
                imageView.image = img
            }
        }.resume()
            
    }
}
