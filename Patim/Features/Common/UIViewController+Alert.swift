//
//  UIViewController+Alert.swift
//  Patim
//
//  Created by 伊藤瞭汰 on 2026/12/10.
//
import UIKit
import Foundation

extension UIViewController {
    func showErrorAlert(message: String) {
        let alert = UIAlertController(title: "エラー", message: "何かしらのエラーだよ～", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}
