//
//  ARDFavoritesVC.swift
//
//  Created on 2.04.25
//

import UIKit
import SnapKit

protocol ARDFavoritesViewModelProtocol {
    func viewWillAppear()
    func select(type: SketchType)
    var sketches: [Sketch]  { get }
    func toggleFavorite(at indexPath: IndexPath)
    func didSelect(at indexPath: IndexPath)
    func settingsDidTap()
    func premiumDidTap()
    var updateUI: (()-> Void)? { get set }
    func placeholderDidTap()
}

final class ARDFavoritesVC: UIViewController {
    
    private var viewModel: ARDFavoritesViewModelProtocol
    
    private lazy var settingsButton: UIButton = {
        let button = UIButton(type: .system)
        button.setImage(.settings.withRenderingMode(.alwaysOriginal), for: .normal)
        button.addTarget(self, action: #selector(settingsDidTap), for: .touchUpInside)
        return button
    }()
    
    private lazy var premiumButton: UIButton = {
        let button = UIButton(type: .system)
        button.setImage(.premium.withRenderingMode(.alwaysOriginal), for: .normal)
        button.addTarget(self, action: #selector(premiumDidTap), for: .touchUpInside)
        return button
    }()
    
    private lazy var placeholder: FavoritePlaceholder = {
        let view = FavoritePlaceholder()
        view.delegate = self
        view.isHidden = viewModel.sketches.isEmpty
        return view
    }()
    
    private lazy var segmentControl: SegmentControl = {
        let control = SegmentControl(items: SketchType.allCases.map { $0.title} )
        control.selectedSegmentIndex = 0
        control.backgroundColor = .app00
        let selected = [NSAttributedString.Key.foregroundColor: UIColor.app00, NSAttributedString.Key.font: UIFont.body1]
        let normal = [NSAttributedString.Key.foregroundColor: UIColor.app90, NSAttributedString.Key.font: UIFont.body2]
        UISegmentedControl.appearance().setTitleTextAttributes(selected, for: .selected)
        UISegmentedControl.appearance().setTitleTextAttributes(normal, for: .normal)
        control.addTarget(self, action: #selector(segmentChanged(_:)), for: .valueChanged)
        return control
    }()
    
    private lazy var collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.minimumInteritemSpacing = 16
        layout.minimumLineSpacing = 16
        layout.sectionInset = .init(top: 8, left: 16, bottom: 16, right: 16)
        let collection = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collection.backgroundColor = .clear
        collection.delegate = self
        collection.dataSource = self
        collection.register(SketchesCell.self, forCellWithReuseIdentifier: "\(SketchesCell.self)")
        return collection
    }()
    
    init(viewModel: ARDFavoritesViewModelProtocol) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) { fatalError() }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        bind()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        viewModel.viewWillAppear()
    }
    
    private func bind() {
        viewModel.updateUI = { [weak self] in
            DispatchQueue.main.async { [weak self] in
                guard let self else { return }
                collectionView.reloadData()
                collectionView.isHidden = viewModel.sketches.isEmpty
                placeholder.isHidden = !viewModel.sketches.isEmpty
                placeholder.config(for: SketchType.allCases[segmentControl.selectedSegmentIndex])
            }
        }
    }
    
    private func setupUI() {
        view.backgroundColor = .app05
        navigationItem.leftBarButtonItem = UIBarButtonItem(customView: settingsButton)
        navigationItem.rightBarButtonItem = UIBarButtonItem(customView: premiumButton)
        view.addSubview(segmentControl)
        view.addSubview(collectionView)
        view.addSubview(placeholder)
        
        segmentControl.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide).inset(16)
            make.horizontalEdges.equalToSuperview().inset(16)
        }
        
        collectionView.snp.makeConstraints { make in
            make.top.equalTo(segmentControl.snp.bottom).offset(8)
            make.horizontalEdges.bottom.equalToSuperview()
        }
        
        placeholder.snp.makeConstraints { make in
            make.center.equalToSuperview()
            make.horizontalEdges.equalToSuperview()
        }
    }
    
    @objc func segmentChanged(_ sender: UISegmentedControl) {
        viewModel.select(type: SketchType.allCases[sender.selectedSegmentIndex])
    }
    
    @objc private func settingsDidTap() {
        viewModel.settingsDidTap()
    }
    @objc private func premiumDidTap() {
        viewModel.premiumDidTap()
    }
}

extension ARDFavoritesVC: UICollectionViewDataSource, UICollectionViewDelegate, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        viewModel.sketches.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "\(SketchesCell.self)", for: indexPath) as? SketchesCell
        let isPro = indexPath.row != 0
        cell?.config(for: viewModel.sketches[indexPath.row], isPro: isPro)
        cell?.didChangeIsFavorite = { [weak self] in
            self?.viewModel.toggleFavorite(at: indexPath)
        }
        return cell ?? UICollectionViewCell()
    }
    
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        guard let flowLayout = collectionViewLayout as? UICollectionViewFlowLayout else { return .zero }
        let space: CGFloat = flowLayout.minimumInteritemSpacing + flowLayout.sectionInset.left + flowLayout.sectionInset.right
        let width: CGFloat = (collectionView.frame.size.width - space) / 2
        return CGSize(width: width, height: width * 1.36)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        collectionView.deselectItem(at: indexPath, animated: true)
        viewModel.didSelect(at: indexPath)
    }
    
}


extension ARDFavoritesVC: FavoritePlaceholderDelegate {
    func buttonDidTap() {
        viewModel.placeholderDidTap()
    }
}
