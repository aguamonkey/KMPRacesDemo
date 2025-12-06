//
//  RacesViewController.swift
//  iosApp
//
//  Created by Joshua Browne on 06/12/2025.
//

import Foundation
import UIKit
import Combine

final class RacesViewController: UITableViewController {

    private let viewModel: RacesViewModel
    private var cancellables = Set<AnyCancellable>()

    init(viewModel: RacesViewModel) {
        self.viewModel = viewModel
        super.init(style: .insetGrouped)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()

        title = "Races (UIKit)"
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "RaceCell")

        // 🔗 Combine: subscribe to @Published races
        viewModel.$races
            .receive(on: DispatchQueue.main)
            .sink { [weak self] _ in
                self?.tableView.reloadData()
            }
            .store(in: &cancellables)

        // Optional: you could also listen for error / loading if you want.

        // Kick off load
        Task { [weak self] in
            await self?.viewModel.load()
        }
    }

    // MARK: - Table data source

    override func tableView(_ tableView: UITableView,
                            numberOfRowsInSection section: Int) -> Int {
        viewModel.races.count
    }

    override func tableView(_ tableView: UITableView,
                            cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "RaceCell",
                                                 for: indexPath)
        let race = viewModel.races[indexPath.row]

        var content = cell.defaultContentConfiguration()
        content.text = race.name
        content.secondaryText = "\(race.venue ?? "Unknown venue") • \(race.startTime)"
        cell.contentConfiguration = content

        return cell
    }
}
