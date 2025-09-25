//
//  NewsDetailViewController.swift
//  NewsApp
//
//  Created by Hala Zyod on 25/09/2025.
//

import UIKit

class NewsDetailViewController: UIViewController {

    private let article: Article
    private let imageView = UIImageView()
    private let titleLabel = UILabel()
    private let autherLabel = UILabel()
    private let descriptionLabel = UILabel()
    
    init(article: Article) {
        self.article = article
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        
        [imageView, titleLabel, autherLabel, descriptionLabel].forEach({$0.translatesAutoresizingMaskIntoConstraints = false})
        
        titleLabel.font = .boldSystemFont(ofSize: 22)
        titleLabel.numberOfLines = 0
        autherLabel.textColor = .secondaryLabel
        descriptionLabel.numberOfLines = 0
        
        [imageView, titleLabel, autherLabel, descriptionLabel].forEach({view.addSubview($0)})
        
        NSLayoutConstraint.activate([
            imageView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
            imageView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            imageView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            imageView.heightAnchor.constraint(equalToConstant: 200),
            
            titleLabel.topAnchor.constraint(equalTo: imageView.bottomAnchor, constant: 12),
            titleLabel.leadingAnchor.constraint(equalTo: imageView.leadingAnchor),
            titleLabel.trailingAnchor.constraint(equalTo: imageView.trailingAnchor),
            
            autherLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 6),
            autherLabel.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor),
            autherLabel.trailingAnchor.constraint(equalTo: titleLabel.trailingAnchor),
            
            
            descriptionLabel.topAnchor.constraint(equalTo: autherLabel.bottomAnchor, constant: 12),
            descriptionLabel.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor),
            descriptionLabel.trailingAnchor.constraint(equalTo: titleLabel.trailingAnchor),
            descriptionLabel.bottomAnchor.constraint(lessThanOrEqualTo: view.bottomAnchor, constant: -20)
    ])
        
        titleLabel.text = article.title
        autherLabel.text = article.author ?? article.source.name
        descriptionLabel.text = article.descriptions ?? "No Description"
        ImageLoader.shared.load(URL(string: article.urlToImage ?? ""), into: imageView)
    }

}
