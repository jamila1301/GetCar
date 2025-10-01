//
//  PrivacyViewController.swift
//  GetCar
//
//  Created by Jamila Mahammadli on 29.09.25.
//

import UIKit
import SnapKit

final class PrivacyViewController: UIViewController {
    
    private func setupNavigationBarLeftButton() {
        let leftBarButton = UIBarButtonItem(
            image: .close,
            style: .done,
            target: self,
            action: #selector(didTapCancelButton)
        )
        leftBarButton.tintColor = .lightGrayPrimary
        navigationItem.setLeftBarButton(leftBarButton, animated: true)
    }
    
    private let aboutLabel: UILabel = {
        let v = UILabel()
        v.text = "registration_certificate".localized()
        v.font = .systemFont(ofSize: 16)
        v.numberOfLines = .zero
        return v
    }()
    
    private let mainView: UIView = {
        let v = UIView()
        v.backgroundColor = .white
        v.layer.cornerRadius = 20
        return v
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "privacy_policy".localized()
        setupUI()
        setupNavigationBarLeftButton()
        LanguageManager.shared.addLanguageChangeListener { [weak self] in
            self?.didChangeLanguage()
        }
    }
    
    private func setupUI() {
        view.backgroundColor = .lightGrayPrimary
        view.addSubview(mainView)
        mainView.addSubview(aboutLabel)
        
        aboutLabel.snp.makeConstraints { make in
            make.edges.equalToSuperview().inset(16)
        }
        
        mainView.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide).offset(8)
            make.horizontalEdges.equalTo(view.safeAreaLayoutGuide).inset(16)
        }
    }
    
    @objc private func didTapCancelButton() {
        self.dismiss(animated: true)
    }
    
}

extension PrivacyViewController: LocalizeUpdateable {
    func didChangeLanguage() {
        title = "privacy_policy".localized()
        aboutLabel.text = "registration_certificate".localized()
    }
}
