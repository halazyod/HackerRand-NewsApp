//
//  ViewController.swift
//  NewsApp
//
//  Created by Hala Zyod on 25/09/2025.
//

import UIKit

final class NewListViewController: UIViewController,UITableViewDelegate,UITableViewDataSource {
    
    private let tableView = UITableView()
    private let refresh = UIRefreshControl()
    private let vm = NewsListViewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Top Headlines"
        view.backgroundColor = .systemBackground
        tableView.register(NewsCell.self, forCellReuseIdentifier: NewsCell.reuseID)
        tableView.delegate = self
        tableView.dataSource = self
        tableView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(tableView)
        
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
        
        refresh.addTarget(self, action: #selector(load), for: .valueChanged)
        tableView.refreshControl = refresh
        
        load()
    }
    
    @objc private func load(){
        refresh.beginRefreshing()
        vm.fetch { [weak self] result in
            self?.refresh.endRefreshing()
            switch result{
            case .success():
                self?.tableView.reloadData()

            case .failure(let e):
                self?.showError(e)
            }
        }
    }
    
    private func showError(_ error: Error){
        let action = UIAlertController(title: "Error", message: error.localizedDescription, preferredStyle: .alert)
        action.addAction(UIAlertAction(title: "OK", style: .cancel))
    }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        vm.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: NewsCell.reuseID, for: indexPath) as! NewsCell
        cell.configure(with: vm.cellVM(at: indexPath.row))
        return cell
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        let detail = NewsDetailViewController(article: vm.articles(at: indexPath.row))
        navigationController?.pushViewController(detail, animated: true)
    }


}

