import UIKit

final class BookDetailViewController: UIViewController {
    @IBOutlet private weak var titleLabel: UILabel!
    @IBOutlet private weak var favoriteSwitch: UISwitch!

    private var book: Book
    var favoriteOnChange: ((Bool) -> Void)?

    init(book: Book) {
        self.book = book
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        self.navigationController?.popViewController(animated: true)
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        titleLabel.text = book.title
        favoriteSwitch.isOn = book.isFavorite
    }

    @IBAction private func favoriteSwitchDidChange(_ sender: UISwitch) {
        book.isFavorite = sender.isOn
        favoriteOnChange?(book.isFavorite)
    }
}
