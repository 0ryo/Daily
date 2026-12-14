//
//  OutfitRegisterViewController.swift
//  Patim
//
//  Created by 伊藤瞭汰 on 2026/12/14.
//

import UIKit

final class OutfitRegisterViewController: UIViewController {

    private var store: OutfitStore
    @IBAction private func registerButtonDidTap(_ sender: UIButton) {
        let date = Date()
        store.append(Outfit(date: date))
        print("登録しました！")
        self.navigationController?.popViewController(animated: true)
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    init(store: OutfitStore) {
        self.store = store
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
