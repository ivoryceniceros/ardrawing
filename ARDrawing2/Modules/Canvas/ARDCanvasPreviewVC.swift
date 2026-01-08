//
//  ARDCanvasPreviewVC.swift
//
//  Created on 4.04.25
//

import UIKit
import SnapKit

protocol ARDCanvasPreviewViewModelProtocol {
    var sketch: Sketch { get }
}

final class ARDCanvasPreviewVC: UIViewController {
    
    private let viewModel: ARDCanvasPreviewViewModelProtocol
    
    private lazy var lockButton: UIButton = {
        let button = UIButton(type: .custom)
        button.setImage(.lock0.withRenderingMode(.alwaysOriginal), for: .normal)
        button.setImage(.lock1.withRenderingMode(.alwaysOriginal), for: .selected)
        button.addTarget(self, action: #selector(lockDidTap), for: .touchUpInside)
        return button
    }()

    private lazy var cameraView: UIView = {
        let view = UIView()
        view.clipsToBounds = true
        return view
    }()
    
    private lazy var imageView: UIImageView = {
        let view = UIImageView(image: viewModel.sketch.image)
        view.contentMode = .scaleAspectFit
        view.isUserInteractionEnabled = false
        view.clipsToBounds = true
        return view
    }()
    
    
    private lazy var gridView: UIImageView = {
        let view = UIImageView()
        return view
    }()
    
    private lazy var topControlPanel: CanvasTopContolPanel = {
        let view = CanvasTopContolPanel()
        view.delegate = self
        return view
    }()
    
    private lazy var toolsBar: ToolsView = {
        let view = ToolsView()
        view.delegate = self
        return view
    }()
    
    private lazy var tabBar: CanvasPreviewTabBar = {
        let view = CanvasPreviewTabBar()
        view.delegate = self
        return view
    }()
    
    init(viewModel: ARDCanvasPreviewViewModelProtocol) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) { fatalError() }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        topControlPanel.isOpen = false
        toolsBar.snp.updateConstraints { $0.height.equalTo(0)}
        toolsBar.alpha = 0
    }
    
    private func setupUI() {
        view.backgroundColor = .app05
        title = viewModel.sketch.name ?? .CameraPreview.canvas
        navigationItem.rightBarButtonItem = UIBarButtonItem(customView: lockButton)
        
        view.addSubview(cameraView)
        cameraView.addSubview(imageView)
        cameraView.addSubview(topControlPanel)
        view.addSubview(gridView)
        view.addSubview(toolsBar)
        view.addSubview(tabBar)
        
        cameraView.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide).inset(16)
            make.horizontalEdges.equalToSuperview().inset(16)
            make.bottom.equalTo(toolsBar.snp.top)
        }
        
        imageView.snp.makeConstraints { make in
            make.edges.equalTo(cameraView)
        }
        
        gridView.snp.makeConstraints { make in
            make.edges.equalTo(imageView)
        }
        
        topControlPanel.snp.makeConstraints { make in
            make.bottom.equalToSuperview().inset(16)
            make.horizontalEdges.equalToSuperview()
        }
        
        toolsBar.snp.makeConstraints { make in
            make.horizontalEdges.equalToSuperview()
            make.bottom.equalTo(tabBar.snp.top)
        }
        
        tabBar.snp.makeConstraints { make in
            make.bottom.horizontalEdges.equalToSuperview()
        }
    }
    
    @objc private func lockDidTap() {
        lockButton.isSelected.toggle()
        UIApplication.shared.isIdleTimerDisabled = lockButton.isSelected
        tabBar.isUserInteractionEnabled = !lockButton.isSelected
        topControlPanel.isUserInteractionEnabled = !lockButton.isSelected
        toolsBar.isUserInteractionEnabled = !lockButton.isSelected
    }
}

extension ARDCanvasPreviewVC: CanvasBarViewDelegate {
    func didSelect(_ state: CameraBarViewState?) {
        toolsBar.config(for: state)
        topControlPanel.isOpen = true
        hide(false)
    }
}

extension ARDCanvasPreviewVC: ToolsViewDelegate {
    func gridDidChange(_ state: GridControlsState) {
        switch state {
        case .none:
            gridView.image = nil
        case .three:
            gridView.image = .grid3
        case .four:
            gridView.image = .grid4
        case .six:
            gridView.image = .grid6
        }
    }
    
    func zoomDidChange(_ scale: CGFloat) {}
    
    func opacityDidChange(_ opacity: CGFloat) {
        imageView.alpha = opacity
    }
    
    func cameraDidTap() {}
    
}

extension ARDCanvasPreviewVC: CanvasTopContolPanelDelegate {

    
    func flip() {
        imageView.transform = imageView.transform.scaledBy(x: -1, y: 1)
    }
    
    func rotateLeft() {
        imageView.transform = imageView.transform.rotated(by: -.pi / 2)
    }
    
    func rotateRight() {
        imageView.transform = imageView.transform.rotated(by: .pi / 2)
    }
    
    func hide(_ hide: Bool) {
        toolsBar.snp.updateConstraints { make in
            make.height.equalTo(hide ? 0 : 76)
        }
        
        UIView.animate(withDuration: 0.3) { [weak self] in
            self?.toolsBar.alpha = hide ? 0 : 1
            self?.view.layoutIfNeeded()
        }
    }
}
