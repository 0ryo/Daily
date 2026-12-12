//
//  ItemDetailViewController.swift
//  Patim
//
//  Created by 伊藤瞭汰 on 2026/11/30.
//

import UIKit

class ItemDetailViewController: UIViewController {
    private let store: ClothingStore
    private let index: Int
    
    private var item: ClothingItem
    
    @IBOutlet private weak var nameLabel: UILabel!
    @IBOutlet private weak var brandLabel: UILabel!
    @IBOutlet private weak var categoryLabel: UILabel!
    @IBOutlet private weak var isReusableLabel: UILabel!
    @IBAction private func editButtonDidTap(_ sender: UIButton) {
        let itemEditViewController = ItemEditViewController(name: item.name, brand: item.brand, category: item.category, isReuse: item.isReusableBeforeWash)
        // 編集結果を受け取る
        itemEditViewController.onEdited = { [weak self] editedItem in
            self?.item = editedItem
            self?.updateLabels()
            
            guard let index = self?.index else { return }
            do {
                try self?.store.replace(at: index, with: editedItem)
            } catch {
                self?.showErrorAlert(message: "データの更新に失敗しました。")
            }
        }
        
        
        if let sheet = itemEditViewController.sheetPresentationController {
            sheet.detents = [.medium()]
        }
        present(itemEditViewController, animated: true)
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        nameLabel.lineBreakMode = .byWordWrapping
        updateLabels()
    }
    
    private func updateLabels() {
        nameLabel.text = item.name
        brandLabel.text = item.brand
        categoryLabel.text = item.category.displayName
        isReusableLabel.text = item.isReusableBeforeWash ? "洗わない" : "洗う"
    }
    
    init(item: ClothingItem, store: ClothingStore, index: Int) {
        self.item = item
        self.store = store
        self.index = index
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
}
