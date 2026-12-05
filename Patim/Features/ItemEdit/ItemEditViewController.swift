//
//  ItemEditViewController.swift
//  Patim
//
//  Created by 伊藤瞭汰 on 2026/12/02.
//

import UIKit

class ItemEditViewController: UIViewController {
    
    let initialName: String
    let initialBrand: String
    var selectedCategory: ClothingCategory
    let selectedIsReuse: Bool
    
    var onEdited: ((ClothingItem) -> Void)?
    
    @IBOutlet private weak var nameField: UITextField!
    @IBOutlet private weak var brandField: UITextField!
    @IBOutlet private weak var categoryButton: UIButton!
    @IBOutlet private weak var washSwitch: UISwitch!
    @IBOutlet private weak var registerErrorLabel: UILabel!
    @IBAction private func editButtonDidTap(_ sender: UIButton) {
        guard let editedItem = ClothingItem.init(name: nameField.text ?? "", brand: brandField.text ?? "", category: selectedCategory, isReusableBeforeWash: washSwitch.isOn) else {
            registerErrorLabel.text = "名前とブランド名を入力してください"
            return
        }
        onEdited?(editedItem)
        self.dismiss(animated: true)
    }
    @IBAction private func cancelButtonDidTap(_ sender: UIButton) {
        self.dismiss(animated: true)
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        let categories = ClothingCategory.allCases.map { category in
            UIAction(title: category.displayName, state: self.selectedCategory == category ? .on : .off) { [weak self] _ in
                self?.selectedCategory = category
            }
        }
        
        categoryButton.menu = UIMenu(children: categories)
        categoryButton.showsMenuAsPrimaryAction = true
        categoryButton.changesSelectionAsPrimaryAction = true
        
        nameField.text = initialName
        brandField.text = initialBrand
        washSwitch.isOn = selectedIsReuse
    }
    
    init(name: String, brand: String, category: ClothingCategory, isReuse: Bool) {
        self.initialName = name
        self.initialBrand = brand
        self.selectedCategory = category
        self.selectedIsReuse = isReuse
        
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
