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
    
    @IBAction private func topsSelectButtonDidTap(_ sender: UIButton) {
        let outfitSelectViewController = OutfitSelectViewController(category: .tops, clothingStore: clothingStore, outfitStore: outfitStore)
        if let sheet = outfitSelectViewController.sheetPresentationController {
            sheet.detents = [.medium()]
        }
        present(outfitSelectViewController, animated: true)
    }
    @IBAction private func pantsSelectButtonDidTap(_ sender: UIButton) {
        let outfitSelectViewController = OutfitSelectViewController(category: .pants, clothingStore: clothingStore, outfitStore: outfitStore)
        if let sheet = outfitSelectViewController.sheetPresentationController {
            sheet.detents = [.medium()]
        }
        present(outfitSelectViewController, animated: true)
    }
    @IBAction private func outerSelectButtonDidTap(_ sender: UIButton) {
        let outfitSelectViewController = OutfitSelectViewController(category: .outer, clothingStore: clothingStore, outfitStore: outfitStore)
        if let sheet = outfitSelectViewController.sheetPresentationController {
            sheet.detents = [.medium()]
        }
        present(outfitSelectViewController, animated: true)
    }
    @IBAction private func otherSelectButtonDidTap(_ sender: UIButton) {
        let outfitSelectViewController = OutfitSelectViewController(category: .other, clothingStore: clothingStore, outfitStore: outfitStore)
        if let sheet = outfitSelectViewController.sheetPresentationController {
            sheet.detents = [.medium()]
        }
        present(outfitSelectViewController, animated: true)
    }
    
    @IBAction private func registerButtonDidTap(_ sender: UIButton) {
        let date = Date()
        outfitStore.append(Outfit(date: date))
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
