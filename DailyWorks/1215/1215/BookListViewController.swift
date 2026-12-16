import UIKit

final class BookListViewController: UIViewController {
    @IBOutlet private weak var tableView: UITableView!
    // XIB に置いた「お気に入りはまだありません」のラベルに接続する
    @IBOutlet private weak var emptyLabel: UILabel!

    private let cellIdentifier = "BookCell"
    private var books: [Book] = [
        Book(title: "Swift 入門", isFavorite: false),
        Book(title: "UIKit の教科書", isFavorite: true),
        Book(title: "リーダブルコード", isFavorite: false),
    ]

    private var isShowingFavoritesOnly = false

    // 一覧に出す本
    private var displayedBooks: [Book] {
        if isShowingFavoritesOnly {
            books.filter{ $0.isFavorite }
        } else {
            books
        }
    }

    override func viewWillAppear(_ animated: Bool) {
        updateList()
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "本棚"
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: cellIdentifier)
        tableView.dataSource = self
        tableView.delegate = self
        navigationItem.rightBarButtonItem = UIBarButtonItem(title: "★だけ", style: .plain, target: self, action: #selector(filterButtonDidTap))
        updateList()
    }

    @objc private func filterButtonDidTap() {
        isShowingFavoritesOnly.toggle()
        updateList()
    }

    // 一覧と emptyLabel を、今の displayedBooks に合わせる
    private func updateList() {
        tableView.reloadData()
        emptyLabel.isHidden = !displayedBooks.isEmpty
    }
}

extension BookListViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        displayedBooks.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let book = displayedBooks[indexPath.row]
        let cell = tableView.dequeueReusableCell(withIdentifier: cellIdentifier, for: indexPath)
        var config = cell.defaultContentConfiguration()
        config.text = book.isFavorite ? "★ \(book.title)" : book.title
        cell.contentConfiguration = config
        return cell
    }
}

extension BookListViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let selectedBook = displayedBooks[indexPath.row]
        let detailViewController = BookDetailViewController(book: selectedBook)
        navigationController?.pushViewController(detailViewController, animated: true)
        guard let index = books.firstIndex(where: { $0.id == selectedBook.id }) else { return }
        detailViewController.favoriteOnChange = {
            self.books[index].isFavorite = $0
        }
    }
}
