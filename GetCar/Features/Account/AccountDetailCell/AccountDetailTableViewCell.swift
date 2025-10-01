//
//  AccountDetailTableViewCell.swift
//  GetCar
//
//  Created by Jamila Mahammadli on 29.09.25.
//

import UIKit
import SnapKit
import FirebaseAuth

final class AccountDetailTableViewCell: UITableViewCell {
    
    private let profileImageView: UIImageView = {
        let v = UIImageView()
        v.contentMode = .scaleAspectFill
        v.layer.cornerRadius = 20
        v.clipsToBounds = true
        return v
    }()
    
    private let emailLabel: UILabel = {
        let v = UILabel()
        v.font = .systemFont(ofSize: 16)
        v.numberOfLines = .zero
        return v
    }()
    
    private let dateLabel: UILabel = {
        let v = UILabel()
        v.font = .systemFont(ofSize: 14)
        v.textColor = .darkGrayPrimary
        v.numberOfLines = .zero
        return v
    }()
    
    private let rightImageView: UIImageView = {
        let v = UIImageView()
        v.image = .arrowRight
        v.contentMode = .scaleAspectFit
        return v
    }()
    
    private let labelsStackView: UIStackView = {
        let v = UIStackView()
        v.axis = .vertical
        v.spacing = 2
        return v
    }()
    
    private let mainStackView: UIStackView = {
        let v = UIStackView()
        v.axis = .horizontal
        v.spacing = 12
        v.alignment = .center
        return v
    }()
    
    private let mainView: UIView = {
        let v = UIView()
        v.backgroundColor = .white
        v.layer.cornerRadius = 20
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
        [emailLabel, dateLabel].forEach { v in
            labelsStackView.addArrangedSubview(v)
        }
        
        [profileImageView, labelsStackView, rightImageView].forEach { v in
            mainStackView.addArrangedSubview(v)
        }
        mainView.addSubview(mainStackView)
        
        profileImageView.snp.makeConstraints { make in
            make.size.equalTo(40)
        }
        
        rightImageView.snp.makeConstraints { make in
            make.size.equalTo(24)
        }
        
        mainStackView.snp.makeConstraints { make in
            make.edges.equalToSuperview().inset(16)
        }
        
        mainView.snp.makeConstraints { make in
            make.verticalEdges.equalTo(contentView.safeAreaLayoutGuide).inset(5)
            make.horizontalEdges.equalTo(contentView.safeAreaLayoutGuide).inset(16)
        }
    }
}

extension AccountDetailTableViewCell {
    struct Item {
        let image: String?
        let email: String
        let date: String
    }
    
    func configure(item: Item) {
        if let photoURL = item.image {
            self.profileImageView.downloadImage(from: photoURL)
        } else {
            self.profileImageView.image = .frame18
        }
        emailLabel.text = item.email
        dateLabel.text = item.date

        
    }
}
