//
//  ARDPreviewVC.swift
//
//  Created on 4.04.25
//

import UIKit
import SnapKit

protocol ARDPreviewViewModelProtocol {
    var sketch: Sketch { get }
    func likeDidTap()
    func canvasDidTap()
    func cameraDidTap()
}

final class ARDPreviewVC: UIViewController {
    
    private let viewModel: ARDPreviewViewModelProtocol
    
    private lazy var likeButton: UIButton = {
        let button = UIButton(type: .custom)
        button.isSelected = viewModel.sketch.isFavorite
        button.isHidden = viewModel.sketch.type == .uploaded
        button.setImage(.heart0.withRenderingMode(.alwaysOriginal), for: .normal)
        button.setImage(.heart1.withRenderingMode(.alwaysOriginal), for: .selected)
        button.addTarget(self, action: #selector(likeDidTap), for: .touchUpInside)
        return button
    }()

    
    private lazy var imageView: UIImageView = {
        let view = UIImageView(image: viewModel.sketch.image)
        view.contentMode = .scaleAspectFit
        return view
    }()
    
    private lazy var durationImageView: UIImageView = {
        let view = UIImageView(image: .duration)
        view.isHidden = viewModel.sketch.type == .uploaded
        return view
    }()
    
    private lazy var durationTitleLabel: UILabel = {
        let label = UILabel()
        label.text = .Preview.average_drawing_time
        label.isHidden = viewModel.sketch.type == .uploaded
        label.font = .subtitle1
        label.textColor = .app90
        label.textAlignment = .natural
        return label
    }()
    
    private lazy var durationValueLabel: UILabel = {
        let label = UILabel()
        label.text = viewModel.sketch.drawDuration?.rawValue
        label.isHidden = viewModel.sketch.type == .uploaded
        label.font = .subtitle3
        label.textColor = .primary500
        label.textAlignment = .natural
        return label
    }()
    
    private lazy var canvasButton: UIButton = {
       let button = UIButton(type: .system)
        button.setTitle(.Preview.canvas, for: .normal)
        button.setBackgroundColor(.clear, for: .normal)
        button.cornerRadius = 48/2
        button.addBorder(color: .primary500, width: 2)
        button.setTitleColor(.primary500, for: .normal)
        button.addTarget(self, action: #selector(canvasDidTap), for: .touchUpInside)
        return button
    }()
    
    private lazy var cameraButton: UIButton = {
       let button = UIButton(type: .system)
        button.setTitle(.Preview.camera, for: .normal)
        button.setBackgroundColor(.primary500, for: .normal)
        button.cornerRadius = 48/2
        button.setTitleColor(.app00, for: .normal)
        button.addTarget(self, action: #selector(cameraDidTap), for: .touchUpInside)
        return button
    }()
    
    init(viewModel: ARDPreviewViewModelProtocol) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) { fatalError() }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        navigationItem.backButtonTitle = ""
        navigationItem.rightBarButtonItem = UIBarButtonItem(customView: likeButton)
    }
    
    private func setupUI() {
        view.backgroundColor = .app05
        title = viewModel.sketch.name ?? .CameraPreview.canvas
        view.addSubview(imageView)
        view.addSubview(durationImageView)
        view.addSubview(durationTitleLabel)
        view.addSubview(durationValueLabel)
        view.addSubview(canvasButton)
        view.addSubview(cameraButton)
        
        imageView.snp.makeConstraints { make in
            make.top.horizontalEdges.equalTo(view.safeAreaLayoutGuide).inset(16)
            make.height.equalTo(imageView.snp.width)
        }
        
        durationImageView.snp.makeConstraints { make in
            make.size.equalTo(40)
            make.leading.equalToSuperview().inset(24)
            make.top.equalTo(imageView.snp.bottom).offset(26)
        }
        
        durationTitleLabel.snp.makeConstraints { make in
            make.leading.equalTo(durationImageView.snp.trailing).offset(8)
            make.centerY.equalTo(durationImageView)
        }
        
        durationValueLabel.snp.makeConstraints { make in
            make.leading.equalTo(durationTitleLabel.snp.trailing).offset(33)
            make.centerY.equalTo(durationImageView)
        }
        
        canvasButton.snp.makeConstraints { make in
            make.leading.equalToSuperview().inset(16)
            make.bottom.equalTo(view.safeAreaLayoutGuide).inset(1)
            make.height.equalTo(48)
        }
        
        cameraButton.snp.makeConstraints { make in
            make.leading.equalTo(canvasButton.snp.trailing).offset(16)
            make.trailing.equalToSuperview().inset(16)
            make.width.bottom.height.equalTo(canvasButton)
        }
        
    }
    
    @objc private func likeDidTap() {
        likeButton.isSelected.toggle()
        viewModel.likeDidTap()
    }
    
    @objc private func canvasDidTap() {
        viewModel.canvasDidTap()
    }
    
    @objc private func cameraDidTap() {
        viewModel.cameraDidTap()
    }
}




