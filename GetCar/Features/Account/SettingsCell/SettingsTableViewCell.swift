//
//  SettingsTableViewCell.swift
//  GetCar
//
//  Created by Jamila Mahammadli on 30.09.25.
//

import UIKit
import SnapKit

enum SettingsItemType {
    case aboutUs
    case contactUs
    case termsOfUse
    case privacyNotice
    case appLanguage
}

final class SettingsTableViewCell: UITableViewCell {
    
    private let leftImageView: UIImageView = {
        let v = UIImageView()
        v.contentMode = .scaleAspectFit
        return v
    }()
    
    private let detailLabel: UILabel = {
        let v = UILabel()
        v.font = .systemFont(ofSize: 16)
        v.numberOfLines = .zero
        return v
    }()
    
    private let rightImageView: UIImageView = {
        let v = UIImageView()
        v.image = .arrowRight
        v.contentMode = .scaleAspectFit
        return v
    }()
    
    private let mainStackView: UIStackView = {
        let v = UIStackView()
        v.axis = .horizontal
        v.spacing = 8
        v.alignment = .center
        return v
    }()
    
    private let mainView: UIView = {
        let v = UIView()
        v.backgroundColor = .white
        v.layer.cornerRadius = 5
        v.clipsToBounds = true
        return v
    }()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupUI() {
        contentView.backgroundColor = .systemGray6
        contentView.addSubview(mainView)
        
        [leftImageView, detailLabel, rightImageView].forEach { v in
            mainStackView.addArrangedSubview(v)
        }
        mainView.addSubview(mainStackView)
        
        leftImageView.snp.makeConstraints { make in
            make.size.equalTo(24)
        }
        
        rightImageView.snp.makeConstraints { make in
            make.size.equalTo(24)
        }
        
        mainStackView.snp.makeConstraints { make in
            make.edges.equalToSuperview().inset(14)
        }
        
        mainView.snp.makeConstraints { make in
            make.top.equalTo(contentView.safeAreaLayoutGuide).inset(5)
            make.horizontalEdges.equalTo(contentView.safeAreaLayoutGuide).inset(16)
        }
    }
}

extension SettingsTableViewCell {
    struct Item {
        let type: SettingsItemType
        let image: UIImage
        let detail: String
    }
    
    func configure(item: Item) {
        self.leftImageView.image = item.image
        self.detailLabel.text = item.detail.localized()
    }
}
