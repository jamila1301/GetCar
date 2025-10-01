//
//  OnboardingViewController.swift
//  GetCar
//
//  Created by Jamila Mahammadli on 29.09.25.
//

import UIKit
import SnapKit

class OnboardingViewController: UIViewController {
    
    private let authManager = FirebaseAuthManagerImpl()
    
    private let logoImageView: UIImageView = {
        let v = UIImageView()
        v.image = .frame4
        v.contentMode = .scaleAspectFit
        return v
    }()
    
    private let titleLabel: UILabel = {
        let v = UILabel()
        v.text = "this_app_is_not_radar".localized()
        v.font = .systemFont(ofSize: 44, weight: .bold)
        v.numberOfLines = .zero
        v.textAlignment = .center
        return v
    }()
    
    private let subtitleLabel: UILabel = {
        let v = UILabel()
        v.text = "enter_number".localized()
        v.textColor = .darkGray
        v.font = .systemFont(ofSize: 20, weight: .regular)
        v.numberOfLines = .zero
        v.textAlignment = .center
        return v
    }()
    
    private let appleImageView: UIImageView = {
        let v = UIImageView()
        v.image = .apple
        v.contentMode = .scaleAspectFit
        return v
    }()
    
    private let appleLabel: UILabel = {
        let v = UILabel()
        v.text = "continue_with_apple".localized()
        v.font = .systemFont(ofSize: 16, weight: .semibold)
        return v
    }()
    
    private lazy var appleView: UIView = {
        let v = UIView()
        v.layer.cornerRadius = 12
        v.backgroundColor = .lightGrayPrimary
        v.isUserInteractionEnabled = true
        
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(didTapApple))
        v.addGestureRecognizer(tapGesture)
        
        return v
    }()
    
    private let googleImageView: UIImageView = {
        let v = UIImageView()
        v.image = .google
        v.contentMode = .scaleAspectFit
        return v
    }()
    
    private let googleLabel: UILabel = {
        let v = UILabel()
        v.text = "continue_with_google".localized()
        v.font = .systemFont(ofSize: 16, weight: .semibold)
        return v
    }()
    
    private lazy var googleView: UIView = {
        let v = UIView()
        v.layer.cornerRadius = 12
        v.backgroundColor = .lightGrayPrimary
        v.isUserInteractionEnabled = true
        
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(didTapGoogle))
        v.addGestureRecognizer(tapGesture)
        return v
    }()
    
    private let infoLabel: UILabel = {
        let v = UILabel()
        v.text = "by_continuing".localized()
        v.font = .systemFont(ofSize: 14)
        v.textColor = .darkGrayPrimary
        return v
    }()
    
    private let termsLabel: UILabel = {
        let v = UILabel()
        v.text = "terms_of_use".localized()
        v.font = .systemFont(ofSize: 14, weight: .bold)
        v.textColor = .black
        return v
    }()
    
    private let andLabel: UILabel = {
        let v = UILabel()
        v.text = "and".localized()
        v.font = .systemFont(ofSize: 14)
        v.textColor = .darkGrayPrimary
        return v
    }()
    
    private lazy var privacyLabel: UILabel = {
        let v = UILabel()
        v.text = "privacy_notice".localized()
        v.font = .systemFont(ofSize: 14, weight: .bold)
        v.textColor = .black
        v.isUserInteractionEnabled = true
        
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(didTapPrivacy))
        v.addGestureRecognizer(tapGesture)
        
        return v
    }()
    
    private let endLabel: UILabel = {
        let v = UILabel()
        v.text = "you_accept".localized()
        v.font = .systemFont(ofSize: 14)
        v.textColor = .darkGrayPrimary
        return v
    }()
    
    private let topLabelStackView: UIStackView = {
        let v = UIStackView()
        v.axis = .vertical
        v.spacing = 12
        return v
    }()
    
    private let topStackView: UIStackView = {
        let v = UIStackView()
        v.axis = .vertical
        v.spacing = 24
        return v
    }()
    
    private let appleStackView: UIStackView = {
        let v = UIStackView()
        v.axis = .horizontal
        v.spacing = 8
        return v
    }()
    
    private let googleStackView: UIStackView = {
        let v = UIStackView()
        v.axis = .horizontal
        v.spacing = 8
        return v
    }()
    
    private let labels1StackView: UIStackView = {
        let v = UIStackView()
        v.axis = .horizontal
        v.spacing = 2
        v.alignment = .center
        return v
    }()
    
    private let labels2StackView: UIStackView = {
        let v = UIStackView()
        v.axis = .horizontal
        v.spacing = 2
        v.alignment = .center
        return v
    }()
    
    private let mainLabelsStackView: UIStackView = {
        let v = UIStackView()
        v.axis = .vertical
        v.spacing = 2
        v.alignment = .center
        return v
    }()
    
    private let buttonsStackView: UIStackView = {
        let v = UIStackView()
        v.axis = .vertical
        v.spacing = 8
        return v
    }()
    
    private let bottomStackView: UIStackView = {
        let v = UIStackView()
        v.axis = .vertical
        v.spacing = 16
        return v
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        LanguageManager.shared.addLanguageChangeListener { [weak self] in
            self?.didChangeLanguage()
        }
        
        authManager.view = self
    }
    
    private func setupUI() {
        view.backgroundColor = .white
        
        [topStackView, bottomStackView].forEach { v in
            view.addSubview(v)
        }
        
        [titleLabel, subtitleLabel].forEach { v in
            topLabelStackView.addArrangedSubview(v)
        }
        
        [logoImageView, topLabelStackView].forEach { v in
            topStackView.addArrangedSubview(v)
        }
        
        [appleImageView, appleLabel].forEach { v in
            appleStackView.addArrangedSubview(v)
        }
        
        [googleImageView, googleLabel].forEach { v in
            googleStackView.addArrangedSubview(v)
        }
        
        appleView.addSubview(appleStackView)
        googleView.addSubview(googleStackView)
        
        [infoLabel, termsLabel, andLabel].forEach { v in
            labels1StackView.addArrangedSubview(v)
        }
        
        [privacyLabel, endLabel].forEach { v in
            labels2StackView.addArrangedSubview(v)
        }
        
        [labels1StackView, labels2StackView].forEach { v in
            mainLabelsStackView.addArrangedSubview(v)
        }
        
        [appleView, googleView].forEach { v in
            buttonsStackView.addArrangedSubview(v)
        }
        
        [buttonsStackView, mainLabelsStackView].forEach { v in
            bottomStackView.addArrangedSubview(v)
        }
        
        logoImageView.snp.makeConstraints { make in
            make.size.equalTo(88)
        }
        
        appleImageView.snp.makeConstraints { make in
            make.size.equalTo(24)
        }
        
        googleImageView.snp.makeConstraints { make in
            make.size.equalTo(24)
        }
        
        appleStackView.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.verticalEdges.equalToSuperview().inset(16)
            make.center.equalToSuperview()
        }
        
        googleStackView.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.verticalEdges.equalToSuperview().inset(16)
            make.center.equalToSuperview()
        }
        
        topStackView.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide).offset(120)
            make.horizontalEdges.equalTo(view.safeAreaLayoutGuide).inset(16)
        }
        
        bottomStackView.snp.makeConstraints { make in
            make.bottom.equalTo(view.safeAreaLayoutGuide).inset(24)
            make.horizontalEdges.equalTo(view.safeAreaLayoutGuide).inset(16)
        }
    }
    
    @objc private func didTapPrivacy() {
        let vc = PrivacyViewController()
        let nav = UINavigationController(rootViewController: vc)
        nav.modalPresentationStyle = .pageSheet
        present(nav, animated: true)
    }
    
    @objc private func didTapApple() {
        authManager.authWithApple()
    }
    
    @objc private func didTapGoogle() {
        authManager.authWithGoogle()

    }
}

extension OnboardingViewController: LocalizeUpdateable {
    func didChangeLanguage() {
        titleLabel.text = "this_app_is_not_radar".localized()
        subtitleLabel.text = "enter_number".localized()
        appleLabel.text = "continue_with_apple".localized()
        googleLabel.text = "continue_with_google".localized()
        infoLabel.text = "by_continuing".localized()
        termsLabel.text = "terms_of_use".localized()
        andLabel.text = "and".localized()
        privacyLabel.text = "privacy_notice".localized()
        endLabel.text = "you_accept".localized()
    }
}
