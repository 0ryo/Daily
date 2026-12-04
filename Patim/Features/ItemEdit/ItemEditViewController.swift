//
//  ItemEditViewController.swift
//  Patim
//
//  Created by 伊藤瞭汰 on 2026/12/02.
//

import UIKit

class ItemEditViewController: UIViewController {
    
    let name: String
    let brand: String
    var category: ClothingCategory
    let isReuse: Bool
    
    var onEdited: ((ClothingItem) -> Void)?
    
    @IBOutlet private weak var nameField: UITextField!
    @IBOutlet private weak var brandField: UITextField!
    @IBOutlet private weak var categoryButton: UIButton!
    @IBOutlet private weak var washSwitch: UISwitch!
    @IBOutlet private weak var registerErrorLabel: UILabel!
    @IBAction private func editButtonDidTap(_ sender: UIButton) {
        let trimmedName = (nameField.text ?? "").trimmingCharacters(in: .whitespacesAndNewlines)
        let trimmedBrand = (brandField.text ?? "").trimmingCharacters(in: .whitespacesAndNewlines)
        guard let editedItem = ClothingItem.init(name: trimmedName, brand: trimmedBrand, category: category, isReusableBeforeWash: washSwitch.isOn) else {
            registerErrorLabel.text = "名前とブランド名を入力してください"
            return
        }
        onEdited?(editedItem)
        self.dismiss(animated: true)
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        let categories = ClothingCategory.allCases.map { category in
            UIAction(title: category.displayName, state: self.category == category ? .on : .off) { [weak self] _ in
                self?.category = category
            }
        }
        
        categoryButton.menu = UIMenu(children: categories)
        categoryButton.showsMenuAsPrimaryAction = true
        categoryButton.changesSelectionAsPrimaryAction = true
        
        nameField.text = name
        brandField.text = brand
        washSwitch.isOn = isReuse
    }
    
    init(name: String, brand: String, category: ClothingCategory, isReuse: Bool) {
        self.name = name
        self.brand = brand
        self.category = category
        self.isReuse = isReuse
        
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
