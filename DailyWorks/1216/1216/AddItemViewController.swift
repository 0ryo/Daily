import UIKit

final class AddItemViewController: UIViewController {
    weak var delegate: AddItemViewControllerDelegate?
    @IBOutlet private weak var nameTextField: UITextField!
    @IBOutlet private weak var categorySegmentedControl: UISegmentedControl!

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "品物を追加"
        // セグメントの並びは Category.allCases と同じ
        categorySegmentedControl.removeAllSegments()
        for (index, category) in Category.allCases.enumerated() {
            categorySegmentedControl.insertSegment(withTitle: category.rawValue, at: index, animated: false)
        }
        categorySegmentedControl.selectedSegmentIndex = 0
        
    }

    @IBAction private func addButtonDidTap(_ sender: UIButton) {
        delegate?.addItemViewController(self, didAdd: ShoppingItem(name: "\(nameTextField.text ?? "")", category: .food),
        navigationController?.popViewController(animated: true)
    }
}

protocol AddItemViewControllerDelegate: AnyObject {
    func addItemViewController(_ controller: AddItemViewController, didAdd item: ShoppingItem)
}
