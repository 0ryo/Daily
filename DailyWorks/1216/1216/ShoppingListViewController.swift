import UIKit

final class ShoppingListViewController: UIViewController {
    @IBOutlet private weak var tableView: UITableView!
    private let cellIdentifier = "ItemCell"
    private var items: [ShoppingItem] = [
        ShoppingItem(name: "牛乳", category: .food),
        ShoppingItem(name: "ティッシュ", category: .daily),
        ShoppingItem(name: "卵", category: .food),
    ]
    var additemViewController: AddItemViewController?

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "買い物リスト"
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: cellIdentifier)
        tableView.dataSource = self
        navigationItem.rightBarButtonItem = UIBarButtonItem(barButtonSystemItem: .add, target: self, action: #selector(addButtonDidTap))
        self.additemViewController?.delegate = self
        
        additemViewController?.delegate = self
        
    }

    @objc private func addButtonDidTap() {
        let addItemViewController = AddItemViewController()
        navigationController?.pushViewController(addItemViewController, animated: true)
    }
}

extension ShoppingListViewController: AddItemViewControllerDelegate {
    func addItemViewController(_ viewController: AddItemViewController, didAdd item: ShoppingItem) {
        items.append(item)
        tableView.reloadData()
    }
}

extension ShoppingListViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        items.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let item = items[indexPath.row]
        let cell = tableView.dequeueReusableCell(withIdentifier: cellIdentifier, for: indexPath)
        var config = cell.defaultContentConfiguration()
        config.text = item.name
        config.secondaryText = item.category.rawValue
        cell.contentConfiguration = config
        return cell
    }
}
