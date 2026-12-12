//
//  OutfitListViewController.swift
//  Patim
//
//  Created by 伊藤瞭汰 on 2026/12/12.
//

import UIKit

class OutfitListViewController: UIViewController {
    
    let store: OutfitStore

    override func viewDidLoad() {
        super.viewDidLoad()

        self.title = "コーディネート"
    }
    
    init(store: OutfitStore) {
        self.store = store
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
