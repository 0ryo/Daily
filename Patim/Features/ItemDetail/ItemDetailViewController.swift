//
//  ItemDetailViewController.swift
//  Patim
//
//  Created by 伊藤瞭汰 on 2026/11/30.
//

import UIKit

class ItemDetailViewController: UIViewController {
    private let item: ClothingItem
    
    @IBOutlet private weak var nameLabel: UILabel!
    @IBOutlet private weak var brandLabel: UILabel!
    @IBOutlet private weak var categoryLabel: UILabel!
    @IBOutlet private weak var isReusableLabel: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        nameLabel.text = item.name
        nameLabel.lineBreakMode = .byWordWrapping
        brandLabel.text = item.brand
        categoryLabel.text = item.category.displayName
        isReusableLabel.text = item.isReusableBeforeWash ? "洗わない" : "洗う"
    }
    
    init(item: ClothingItem) {
        self.item = item
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
}
