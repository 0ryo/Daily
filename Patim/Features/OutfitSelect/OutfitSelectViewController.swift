//
//  OutfitSelectViewController.swift
//  Patim
//
//  Created by 伊藤瞭汰 on 2026/12/17.
//

import UIKit

class OutfitSelectViewController: UIViewController {

    private let category: ClothingCategory
    private var store: OutfitStore
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    init(category: ClothingCategory, store: OutfitStore) {
        self.category = category
        self.store = store
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
