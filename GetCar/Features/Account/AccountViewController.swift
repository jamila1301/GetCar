//
//  AccountViewController.swift
//  GetCar
//
//  Created by Jamila Mahammadli on 29.09.25.
//

import UIKit
import SnapKit

final class AccountViewController: UIViewController {
    
    private let featureToggleHelper: FirebaseRemoteConfigHelperImpl = FirebaseRemoteConfigHelperImpl()
    private lazy var vm = AccountViewModel(featureToggleHelper: featureToggleHelper)
    
    private let titleLabel: UILabel = {
        let v = UILabel()
        v.text = "profile".localized()
        v.font = .systemFont(ofSize: 34, weight: .bold)
        return v
    }()
    
    private lazy var tableView: UITableView = {
        let v = UITableView(frame: .zero, style: .plain)
        v.backgroundColor = .systemGray6
        v.showsHorizontalScrollIndicator = false
        v.showsVerticalScrollIndicator = false
        v.separatorStyle = .none
        v.isScrollEnabled = false
        v.delegate = self
        v.dataSource = self
        v.register(AccountDetailTableViewCell.self, forCellReuseIdentifier: AccountDetailTableViewCell.identifier)
        v.register(CarDetailTableViewCell.self, forCellReuseIdentifier: CarDetailTableViewCell.identifier)
        v.register(SettingsTableViewCell.self, forCellReuseIdentifier: SettingsTableViewCell.identifier)
        return v
    }()
    
    private let bottomLabel: UILabel = {
        let v = UILabel()
        v.text = "app_version".localized()
        v.font = .systemFont(ofSize: 14)
        v.textColor = .darkGrayPrimary
        v.textAlignment = .center
        return v
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        featureToggleHelper.fetchConfigs()
        setupUI()
        navigationController?.setNavigationBarHidden(true, animated: false)
        LanguageManager.shared.addLanguageChangeListener { [weak self] in
            self?.didChangeLanguage()
        }
    }
    
    private func setupUI() {
        view.backgroundColor = .systemGray6
        
        [titleLabel, tableView, bottomLabel].forEach { v in
            view.addSubview(v)
        }
        
        titleLabel.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide).offset(16)
            make.horizontalEdges.equalTo(view.safeAreaLayoutGuide).inset(16)
        }
        
        tableView.snp.makeConstraints { make in
            make.top.equalTo(titleLabel.snp.bottom).offset(16)
            make.horizontalEdges.equalTo(view.safeAreaLayoutGuide)
            make.bottom.equalTo(bottomLabel.snp.top).offset(-12)
        }
        
        bottomLabel.snp.makeConstraints { make in
            make.bottom.equalTo(view.safeAreaLayoutGuide.snp.bottom).inset(90)
            make.horizontalEdges.equalTo(view.safeAreaLayoutGuide).inset(16)
        }
    }
    
}

extension AccountViewController: UITableViewDelegate, UITableViewDataSource {
    func numberOfSections(in tableView: UITableView) -> Int {
        return vm.sections.count
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return vm.sections[section].type.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let section = vm.sections[indexPath.section].type[indexPath.row]
        switch section {
        case .profileDetail(let model):
            if let cell = tableView.dequeueReusableCell(withIdentifier: AccountDetailTableViewCell.identifier, for: indexPath) as? AccountDetailTableViewCell {
                cell.configure(item: model)
                return cell
            }
            return UITableViewCell()
        case .carDetail:
            if let cell = tableView.dequeueReusableCell(withIdentifier: CarDetailTableViewCell.identifier, for: indexPath) as? CarDetailTableViewCell {
                return cell
            }
            return UITableViewCell()
        case .settingsDetail(let model):
            if let cell = tableView.dequeueReusableCell(withIdentifier: SettingsTableViewCell.identifier, for: indexPath) as? SettingsTableViewCell {
                cell.configure(item: model)
                cell.selectionStyle = .none
                return cell
            }
            return UITableViewCell()
        }
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let section = vm.sections[indexPath.section].type[indexPath.row]
        switch section {
        case .settingsDetail(let item):
            switch item.type {
            case .appLanguage:
                let vc = LanguagesViewController()
                if let sheet = vc.sheetPresentationController {
                    if #available(iOS 16.0, *) {
                        sheet.detents = [.custom(resolver: { _ in 160 })]
                    } else {
                        sheet.detents = [.medium()]
                    }
                    sheet.prefersGrabberVisible = true
                }
                present(vc, animated: true)
            case .aboutUs:
                print()
            case .contactUs:
                print()
            case .termsOfUse:
                print()
            case .privacyNotice:
                print()
            }
        case .carDetail:
            print()
        case .profileDetail(_):
            print()
        }
    }
}

extension AccountViewController: LocalizeUpdateable {
    func didChangeLanguage() {
        titleLabel.text = "profile".localized()
        bottomLabel.text = "app_version".localized()
        vm.updateLocalizedStrings()
        tableView.reloadData()
    }
}
