import UIKit

final class LegacyPantryViewController: UITableViewController, UISearchResultsUpdating {
    private let journal: DeskJournal
    private let kitchen: ServiceKitchenStore
    private let search = UISearchController(searchResultsController: nil)
    private let section = UISegmentedControl(items: ["Matches", "Ingredients"])
    private var filter = DeskPantryFilter.all
    private var ingredients: [DeskPantryInventoryItem] = []
    private var matches: [DeskPantryMatch] = []

    init(journal: DeskJournal, kitchen: ServiceKitchenStore) {
        self.journal = journal
        self.kitchen = kitchen
        super.init(style: .insetGrouped)
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) { fatalError("Initialize with the kitchen stores") }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Pantry"
        section.selectedSegmentIndex = 0
        section.addAction(UIAction { [weak self] _ in self?.reloadPantry() }, for: .valueChanged)
        navigationItem.titleView = section
        search.obscuresBackgroundDuringPresentation = false
        search.searchResultsUpdater = self
        search.searchBar.placeholder = "Find an ingredient"
        definesPresentationContext = true
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        reloadPantry()
    }

    func updateSearchResults(for searchController: UISearchController) {
        guard section.selectedSegmentIndex == 1 else { return }
        loadRows()
    }

    private func reloadPantry() {
        let showsInventory = section.selectedSegmentIndex == 1
        navigationItem.searchController = showsInventory ? search : nil
        navigationItem.rightBarButtonItem = showsInventory ? nil : UIBarButtonItem(
            image: UIImage(systemName: "line.3.horizontal.decrease.circle"),
            menu: UIMenu(children: DeskPantryFilter.allCases.map { value in
                UIAction(title: value.rawValue, state: filter == value ? .on : .off) { [weak self] _ in
                    self?.filter = value
                    self?.reloadPantry()
                }
            })
        )
        loadRows()
    }

    private func loadRows() {
        ingredients = DeskPantryService.inventory(matching: search.searchBar.text ?? "", pantry: journal.pantry, onlyInStock: false)
        matches = DeskPantryService.matches(for: journal.pantry, filter: filter)
        tableView.reloadData()
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection sectionIndex: Int) -> Int {
        section.selectedSegmentIndex == 0 ? matches.count : ingredients.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "Pantry row") ?? UITableViewCell(
            style: .subtitle, reuseIdentifier: "Pantry row"
        )
        if section.selectedSegmentIndex == 0 {
            let match = matches[indexPath.row]
            cell.textLabel?.text = match.recipe.title
            cell.detailTextLabel?.text = "\(match.covered) of \(match.recipe.ingredients.count) covered"
            cell.accessoryType = .disclosureIndicator
        } else {
            let item = ingredients[indexPath.row]
            cell.textLabel?.text = item.name
            cell.detailTextLabel?.text = nil
            cell.accessoryType = item.inStock ? .checkmark : .none
        }
        return cell
    }

    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        if section.selectedSegmentIndex == 0 {
            let recipe = matches[indexPath.row].recipe
            let checklist = DeskPantryService.checklist(for: recipe, pantry: journal.pantry)
            navigationController?.pushViewController(
                LegacyPantryChecklistViewController(recipe: recipe, checklist: checklist, kitchen: kitchen),
                animated: true
            )
        } else {
            journal.togglePantryItem(ingredients[indexPath.row].id)
            loadRows()
        }
    }
}

private final class LegacyPantryChecklistViewController: UITableViewController {
    private let recipe: FormRecipe
    private let checklist: [DeskPantryChecklistLine]
    private let kitchen: ServiceKitchenStore

    init(recipe: FormRecipe, checklist: [DeskPantryChecklistLine], kitchen: ServiceKitchenStore) {
        self.recipe = recipe
        self.checklist = checklist
        self.kitchen = kitchen
        super.init(style: .insetGrouped)
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) { fatalError("Initialize with a recipe checklist") }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = recipe.title
        updateShoppingButton()
    }

    private func updateShoppingButton() {
        let rows = DeskPantryShoppingService.ingredientsToAdd(for: checklist, existing: kitchen.items)
        let addButton = UIBarButtonItem(title: "Add missing", primaryAction: UIAction { [weak self] _ in
            self?.kitchen.addIngredients(rows)
            self?.updateShoppingButton()
        })
        addButton.isEnabled = !rows.isEmpty
        navigationItem.rightBarButtonItem = addButton
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        checklist.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "Checklist row") ?? UITableViewCell(
            style: .subtitle, reuseIdentifier: "Checklist row"
        )
        let line = checklist[indexPath.row]
        cell.textLabel?.text = line.ingredient.name
        switch line.status {
        case .available: cell.detailTextLabel?.text = "In stock"
        case .substitute(let name): cell.detailTextLabel?.text = "Use \(name)"
        case .missing: cell.detailTextLabel?.text = "Missing"
        }
        cell.selectionStyle = .none
        return cell
    }
}
