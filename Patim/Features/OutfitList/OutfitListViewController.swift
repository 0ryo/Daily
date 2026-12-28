//
//  OutfitListViewController.swift
//  Patim
//
//  Created by 伊藤瞭汰 on 2026/12/12.
//

import UIKit

final class OutfitListViewController: UIViewController {
    
    private let clothingStore: ClothingStore
    private let outfitStore: OutfitStore
    private let cellIdentifier: String = "OutfitCell"
    
    @IBOutlet private weak var tableView: UITableView!
    
    override func viewDidAppear(_ animated: Bool) {
        tableView.reloadData()
    }

    override func viewDidLoad() {
        super.viewDidLoad()

        self.title = "コーディネート"
        
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: cellIdentifier)
        tableView.dataSource = self
        let registerButton = UIBarButtonItem(image: UIImage(systemName: "plus.app"), style: .plain, target: self, action: #selector(didTapRegister))
        navigationItem.rightBarButtonItem = registerButton
    }
    
    @objc private func didTapRegister() {
        let outfitRegisterViewController = OutfitRegisterViewController(clothingStore: clothingStore, outfitStore: outfitStore)
        navigationController?.pushViewController(outfitRegisterViewController, animated: true)
    }
    
    init(clothingStore: ClothingStore, outfitStore: OutfitStore) {
        self.clothingStore = clothingStore
        self.outfitStore = outfitStore
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func formatDate(_ date: Date) -> String {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy年MM月dd日(EEE)"
        dateFormatter.locale = Locale(identifier: "ja_JP")
        return dateFormatter.string(from: date)
    }
}

extension OutfitListViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.outfitStore.outfits.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let outfit = self.outfitStore.outfitsNewestFirst[indexPath.row]
        let cell = tableView.dequeueReusableCell(withIdentifier: cellIdentifier, for: indexPath)
        var config = cell.defaultContentConfiguration()
        config.text = formatDate(outfit.date)
        
        let outfits = [outfit.tops, outfit.pants, outfit.outer, outfit.other]
            .compactMap{ $0 }
            .flatMap{ $0 }
            .compactMap{ $0.name }
            .joined(separator: "・")
        
        config.secondaryText = "\(outfits)"
        cell.contentConfiguration = config
        return cell
    }
}
