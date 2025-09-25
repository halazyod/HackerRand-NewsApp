//
//  NewsCell.swift
//  NewsApp
//
//  Created by Hala Zyod on 25/09/2025.
//
import UIKit

final class NewsCell:UITableViewCell{
    static let reuseID = "NewsCell"
    let thubm = UIImageView()
    let titlelbl = UILabel()
    let sourceLbl = UILabel()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        thubm.translatesAutoresizingMaskIntoConstraints = false
        titlelbl.translatesAutoresizingMaskIntoConstraints = false
        sourceLbl.translatesAutoresizingMaskIntoConstraints = false
        
        titlelbl.numberOfLines = 2
        sourceLbl.font = .systemFont(ofSize: 13); sourceLbl.textColor = .secondaryLabel
        
        contentView.addSubview(thubm)
        contentView.addSubview(titlelbl)
        contentView.addSubview(sourceLbl)
        
        NSLayoutConstraint.activate([
            thubm.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            thubm.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            thubm.widthAnchor.constraint(equalToConstant: 72),
            thubm.heightAnchor.constraint(equalToConstant: 72),
            
            titlelbl.leadingAnchor.constraint(equalTo: thubm.trailingAnchor, constant: 12),
            titlelbl.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 12),
            titlelbl.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            
            sourceLbl.leadingAnchor.constraint(equalTo: thubm.trailingAnchor),
            sourceLbl.topAnchor.constraint(equalTo: titlelbl.bottomAnchor, constant: 6),
            sourceLbl.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            sourceLbl.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -12)
        ])
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configure(with vm: ArticleCellViewModel){
        titlelbl.text = vm.title
        sourceLbl.text = vm.source
        ImageLoader.shared.load(vm.imageURL, into: thubm)
    }

}
