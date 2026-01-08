//
//  ARDSettingsVC.swift
//
//  Created on 5.04.25
//

import UIKit
import SnapKit

protocol ARDSettingsViewModelProtocol {
    var items: [SettingsItem] { get }
    func didSelect(at indexPath: IndexPath)
}

final class ARDSettingsVC: UIViewController {
    
    private let viewModel: ARDSettingsViewModelProtocol
    
    private lazy var tableView: UITableView = {
        let tableView = UITableView(frame: .zero, style: .plain)
        tableView.backgroundColor = .clear
        tableView.showsVerticalScrollIndicator = false
        tableView.showsHorizontalScrollIndicator = false
        tableView.register(SettingsCell.self, forCellReuseIdentifier: "\(SettingsCell.self)")
        tableView.separatorStyle = .none
        tableView.dataSource = self
        tableView.isScrollEnabled = false
        tableView.delegate = self
        return tableView
    }()
    
    init(viewModel: ARDSettingsViewModelProtocol) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) { fatalError() }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    private func setupUI() {
        title = .Settings.settings
        view.backgroundColor = .app05
        view.addSubview(tableView)
        
        tableView.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide).inset(16)
            make.horizontalEdges.bottom.equalToSuperview().inset(16)
        }
        
    }
}


extension ARDSettingsVC: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        viewModel.items.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "\(SettingsCell.self)", for: indexPath) as? SettingsCell
        cell?.config(for: viewModel.items[indexPath.row])
        return cell ?? UITableViewCell()
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        viewModel.didSelect(at: indexPath)
    }
}

