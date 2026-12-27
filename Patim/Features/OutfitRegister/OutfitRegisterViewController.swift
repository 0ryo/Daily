//
//  OutfitRegisterViewController.swift
//  Patim
//
//  Created by 伊藤瞭汰 on 2026/12/14.
//

import UIKit

final class OutfitRegisterViewController: UIViewController {
    private var clothingStore: ClothingStore
    private var outfitStore: OutfitStore
    
    @IBOutlet private weak var selectedTopsLabel: UILabel!
    @IBOutlet private weak var selectedPantsLabel: UILabel!
    @IBOutlet private weak var selectedOuterLabel: UILabel!
    @IBOutlet private weak var selectedOtherLabel: UILabel!
    
    private var selectedTops: [ClothingItem]? = nil
    private var selectedPants: [ClothingItem]? = nil
    private var selectedOuter: [ClothingItem]? = nil
    private var selectedOther: [ClothingItem]? = nil
    
    @IBAction private func topsSelectButtonDidTap(_ sender: UIButton) {
        let outfitSelectViewController = OutfitSelectViewController(category: .tops, clothingStore: clothingStore, outfitStore: outfitStore)
        if let sheet = outfitSelectViewController.sheetPresentationController {
            sheet.detents = [.medium()]
        }
        outfitSelectViewController.onSelected = { [weak self] selectedItem in
            self?.selectedTops = selectedItem
            self?.selectedTopsLabel.text = selectedItem.compactMap{$0.name}.joined(separator: "・")
        }
        present(outfitSelectViewController, animated: true)
    }
    
    @IBAction private func pantsSelectButtonDidTap(_ sender: UIButton) {
        let outfitSelectViewController = OutfitSelectViewController(category: .pants, clothingStore: clothingStore, outfitStore: outfitStore)
        if let sheet = outfitSelectViewController.sheetPresentationController {
            sheet.detents = [.medium()]
        }
        outfitSelectViewController.onSelected = { [weak self] selectedItem in
            self?.selectedPants = selectedItem
            self?.selectedPantsLabel.text = selectedItem.compactMap{$0.name}.joined(separator: "・")
        }
        present(outfitSelectViewController, animated: true)
    }
    
    @IBAction private func outerSelectButtonDidTap(_ sender: UIButton) {
        let outfitSelectViewController = OutfitSelectViewController(category: .outer, clothingStore: clothingStore, outfitStore: outfitStore)
        if let sheet = outfitSelectViewController.sheetPresentationController {
            sheet.detents = [.medium()]
        }
        outfitSelectViewController.onSelected = { [weak self] selectedItem in
            self?.selectedOuter = selectedItem
            self?.selectedOuterLabel.text = selectedItem.compactMap{$0.name}.joined(separator: "・")
        }
        present(outfitSelectViewController, animated: true)
    }
    
    @IBAction private func otherSelectButtonDidTap(_ sender: UIButton) {
        let outfitSelectViewController = OutfitSelectViewController(category: .other, clothingStore: clothingStore, outfitStore: outfitStore)
        if let sheet = outfitSelectViewController.sheetPresentationController {
            sheet.detents = [.medium()]
        }
        outfitSelectViewController.onSelected = { [weak self] selectedItem in
            self?.selectedOther = selectedItem
            self?.selectedOtherLabel.text = selectedItem.compactMap{$0.name}.joined(separator: "・")
        }
        present(outfitSelectViewController, animated: true)
    }
    
    @IBAction private func registerButtonDidTap(_ sender: UIButton) {
        let date = Date()
        guard let tops = self.selectedTops else {
            showAlert("トップス")
            return
        }
        guard let pants = self.selectedPants else {
            showAlert("パンツ")
            return
        }
        outfitStore.append(Outfit(date: date, tops: tops, pants: pants, outer: self.selectedOuter, other: self.selectedOther))
        print("登録しました！")
        self.navigationController?.popViewController(animated: true)
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    init(clothingStore: ClothingStore, outfitStore: OutfitStore) {
        self.clothingStore = clothingStore
        self.outfitStore = outfitStore
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

extension OutfitRegisterViewController {
    private func showAlert(_ item: String) {
        let alert = UIAlertController(title: "登録できませんでした", message: "\(item)を登録する必要があります。", preferredStyle: .alert)
        let ok = UIAlertAction(title: "OK", style: .default)
        alert.addAction(ok)
        self.present(alert, animated: true, completion: nil)
    }
}
