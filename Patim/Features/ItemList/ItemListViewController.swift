//
//  ItemListViewController.swift
//  Patim
//
//  Created by 伊藤瞭汰 on 2026/11/21.
//

import UIKit

final class ItemListViewController: UIViewController {
    private let cellIdentifier = "ItemCell"
    private let store: ClothingStore
    
    @IBOutlet private weak var tableView: UITableView!
    
    init(store: ClothingStore) {
        self.store = store
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewWillAppear(_ animated: Bool) {
        do {
            try store.load()
        } catch {
            showErrorAlert(message: "データの読み込みに失敗しました。")
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = "アイテム一覧"
        do {
            try store.load()
        } catch {
            showErrorAlert(message: "データの読み込みに失敗しました。")
        }
        let registerButton = UIBarButtonItem(image: UIImage(systemName: "plus.app"), style: .plain, target: self, action: #selector(didTapRegister))
        navigationItem.rightBarButtonItem = registerButton
       
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: cellIdentifier)
        tableView.dataSource = self
        tableView.delegate = self
    }
    @objc private func didTapRegister() {
        let itemRegisterViewController = ItemRegisterViewController(store: store)
        navigationController?.pushViewController(itemRegisterViewController, animated: true)
    }
}

extension ItemListViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        let dividedItems = ClothingItem.divide(items: store.clothes)
        return dividedItems[ClothingCategory.allCases[section]]?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let dividedItems = ClothingItem.divide(items: store.clothes)
        let categorizedItem: [ClothingItem] = dividedItems[ClothingCategory.allCases[indexPath.section]] ?? []
        let item = categorizedItem[indexPath.row]
        
        let cell = tableView.dequeueReusableCell(withIdentifier: cellIdentifier, for: indexPath)
        var config = cell.defaultContentConfiguration()
        cell.textLabel?.numberOfLines=0
        
        let washNote = item.isReusableBeforeWash ? "・毎回は洗わない" : ""
        config.text = "\(item.name)"
        config.secondaryText = (item.category.displayName) + (washNote)
        cell.contentConfiguration = config
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let dividedItems = ClothingItem.divide(items: store.clothes)
        let categorizedItem: [ClothingItem] = dividedItems[ClothingCategory.allCases[indexPath.section]] ?? []
        let item = categorizedItem[indexPath.row]
        guard let index = store.clothes.firstIndex(of: item) else { return } // 選んだ行の実際のindexを特定する
        
        let itemDetailViewController = ItemDetailViewController(item: store.clothes[index], store: store, index: index)
        navigationController?.pushViewController(itemDetailViewController, animated: true)
        tableView.deselectRow(at: indexPath, animated: true)
    }
    
    // スワイプで削除
    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        let dividedItems = ClothingItem.divide(items: store.clothes)
        let categorizedItem: [ClothingItem] = dividedItems[ClothingCategory.allCases[indexPath.section]] ?? []
        let item = categorizedItem[indexPath.row]
        guard let index = store.clothes.firstIndex(of: item) else { return }
        
        do {
            try store.remove(index)
        } catch {
            showErrorAlert(message: "削除できませんでした")
        }
        let indexPaths = [indexPath]
        tableView.deleteRows(at: indexPaths, with: .automatic)
        tableView.reloadData()
    }
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return ClothingCategory.allCases.count
    }
    
    func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        let category = ClothingCategory.allCases[section]
        let categoryName = category.displayName
        var itemCount: Int = 0
        for item in store.clothes where item.category == category {
            itemCount += 1
        }
        
        guard itemCount > 0 else { return nil }
        return "\(categoryName) - \(itemCount)"
    }
}
