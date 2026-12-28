//
//  OutfitSelectViewController.swift
//  Patim
//
//  Created by 伊藤瞭汰 on 2026/12/17.
//

import UIKit

class OutfitSelectViewController: UIViewController {

    private let category: ClothingCategory
    private let clothes: [ClothingItem]
    private let reuseIdentifier = "ClothesCell"
    private var clothingStore: ClothingStore
    private var outfitStore: OutfitStore
    
    var onSelected: (([ClothingItem]) -> Void)?
    
    @IBOutlet private weak var tableView: UITableView!
    @IBAction private func cancelButtonDidTap(_ sender: UIButton) {
        self.dismiss(animated: true)
    }
    
    @IBAction private func confirmButtonDidTap(_ sender: UIButton) {
        let selectedRows = tableView.indexPathsForSelectedRows ?? []
        onSelected?(selectedRows.map { clothes[$0.row] })
        self.dismiss(animated: true)
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: reuseIdentifier)
        tableView.dataSource = self
        tableView.delegate = self
        tableView.allowsMultipleSelection = true
    }
    
    init(category: ClothingCategory, clothingStore: ClothingStore, outfitStore: OutfitStore) {
        self.category = category
        self.outfitStore = outfitStore
        self.clothingStore = clothingStore
        self.clothes = clothingStore.clothes.filter { $0.category == category }
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

extension OutfitSelectViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return clothes.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cloth = clothes[indexPath.row]
        let cell = tableView.dequeueReusableCell(withIdentifier: reuseIdentifier, for: indexPath)
        var config = cell.defaultContentConfiguration()
        config.text = cloth.name
        cell.contentConfiguration = config
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.cellForRow(at: indexPath)?.accessoryType = .checkmark
    }
    
    // didDeselectRowAt
    func tableView(_ tableView: UITableView, didDeselectRowAt indexPath: IndexPath) {
        tableView.cellForRow(at: indexPath)?.accessoryType = .none
    }
}
