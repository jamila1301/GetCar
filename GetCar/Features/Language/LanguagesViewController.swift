//
//  LanguagesViewController.swift
//  GetCar
//
//  Created by Jamila Mahammadli on 30.09.25.
//

import UIKit
import SnapKit

final class LanguagesViewController: UIViewController {
    
    private let languageManager: LanguageManager = .shared
    
    private lazy var engButton: UIButton = {
        let v = UIButton(type: .system)
        v.setTitle("language_en".localized(), for: .normal)
        v.setTitleColor(.black, for: .normal)
        v.layer.cornerRadius = 20
        v.backgroundColor = .lightGrayPrimary
        v.addTarget(self, action: #selector(engLanguageTapped), for: .touchUpInside)
        return v
    }()
    
    private lazy var azButton: UIButton = {
        let v = UIButton(type: .system)
        v.setTitle("language_az".localized(), for: .normal)
        v.setTitleColor(.black, for: .normal)
        v.layer.cornerRadius = 20
        v.backgroundColor = .lightGrayPrimary
        v.addTarget(self, action: #selector(azLanguageTapped), for: .touchUpInside)
        return v
    }()
    
    private let mainStackView: UIStackView = {
        let v = UIStackView()
        v.axis = .vertical
        v.spacing = 16
        v.distribution = .equalSpacing
        return v
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        updateButtonSelection()
        languageManager.addLanguageChangeListener { [weak self] in
            self?.didChangeLanguage()
        }
    }
    
    private func setupUI() {
        view.backgroundColor = .white
        
        view.addSubview(mainStackView)
        
        [engButton, azButton].forEach { v in
            mainStackView.addArrangedSubview(v)
        }
        
        mainStackView.snp.makeConstraints { make in
            make.edges.equalTo(view.safeAreaLayoutGuide).inset(16)
        }
        
        engButton.snp.makeConstraints { make in
            make.height.equalTo(56)
        }
        
        azButton.snp.makeConstraints { make in
            make.height.equalTo(56)
        }
    }
    
    private func updateButtonSelection() {
        let currentLanguage = languageManager.get()
        switch currentLanguage {
        case .en:
            updateSelection(selected: engButton, deselected: azButton)
        case .az:
            updateSelection(selected: azButton, deselected: engButton)
        }
    }
    
    @objc private func engLanguageTapped() {
        languageManager.set(language: .en)
        updateSelection(selected: engButton, deselected: azButton)
        dismiss(animated: true)
    }
    
    @objc private func azLanguageTapped() {
        languageManager.set(language: .az)
        updateSelection(selected: azButton, deselected: engButton)
        dismiss(animated: true)
    }
    
    private func updateSelection(selected: UIButton, deselected: UIButton) {
        selected.backgroundColor = .darkPurplePrimary
        selected.setTitleColor(.white, for: .normal)
        
        deselected.backgroundColor = .lightGrayPrimary
        deselected.setTitleColor(.black, for: .normal)
    }
    
}

extension LanguagesViewController: LocalizeUpdateable {
    func didChangeLanguage() {
        engButton.setTitle("language_en".localized(), for: .normal)
        azButton.setTitle("language_az".localized(), for: .normal)
        updateButtonSelection()
    }
}
