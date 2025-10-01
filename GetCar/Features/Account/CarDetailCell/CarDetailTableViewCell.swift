//
//  CarDetailTableViewCell.swift
//  GetCar
//
//  Created by Jamila Mahammadli on 29.09.25.
//

import UIKit
import SnapKit

final class CarDetailTableViewCell: UITableViewCell {
    
    private let flagImageView: UIImageView = {
        let v = UIImageView()
        v.image = .flag
        v.contentMode = .scaleAspectFit
        return v
    }()
    
    private let seriaImageView: UIImageView = {
        let v = UIImageView()
        v.image = .seria
        v.contentMode = .scaleAspectFit
        return v
    }()
    
    private let numberImageView: UIImageView = {
        let v = UIImageView()
        v.image = .number
        v.contentMode = .scaleAspectFit
        return v
    }()
    
    private let addImageView: UIImageView = {
        let v = UIImageView()
        v.image = .plus
        v.contentMode = .scaleAspectFit
        return v
    }()
    
    private let addLabel: UILabel = {
        let v = UILabel()
        v.text = "add_car".localized()
        v.font = .systemFont(ofSize: 18, weight: .semibold)
        v.numberOfLines = .zero
        return v
    }()
    
    private let leftStackView: UIStackView = {
        let v = UIStackView()
        v.axis = .vertical
        v.spacing = 6
        return v
    }()
    
    private let topStackView: UIStackView = {
        let v = UIStackView()
        v.axis = .horizontal
        v.spacing = 8
        v.alignment = .center
        return v
    }()
    
    private let topView: UIView = {
        let v = UIView()
        v.backgroundColor = .lightGrayPrimary
        v.layer.cornerRadius = 16
        v.clipsToBounds = true
        return v
    }()
    
    private let bottomStackView: UIStackView = {
        let v = UIStackView()
        v.axis = .horizontal
        v.spacing = 9
        return v
    }()
    
    private let mainStackView: UIStackView = {
        let v = UIStackView()
        v.axis = .vertical
        v.spacing = 20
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
        LanguageManager.shared.addLanguageChangeListener { [weak self] in
            self?.didChangeLanguage()
        }
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupUI() {
        contentView.backgroundColor = .systemGray6
        contentView.addSubview(mainView)
        [flagImageView, seriaImageView].forEach { v in
            leftStackView.addArrangedSubview(v)
        }
        
        [leftStackView, numberImageView].forEach { v in
            topStackView.addArrangedSubview(v)
        }
        
        topView.addSubview(topStackView)
        
        [addImageView, addLabel].forEach { v in
            bottomStackView.addArrangedSubview(v)
        }
        
        [topView, bottomStackView].forEach { v in
            mainStackView.addArrangedSubview(v)
        }
        
        mainView.addSubview(mainStackView)
        
        flagImageView.snp.makeConstraints { make in
            make.width.equalTo(33)
            make.height.equalTo(22)
        }
        
        seriaImageView.snp.makeConstraints { make in
            make.width.equalTo(33)
            make.height.equalTo(22)
        }
        
        numberImageView.snp.makeConstraints { make in
            make.width.equalTo(288)
            make.height.equalTo(64)
        }
        
        addImageView.snp.makeConstraints { make in
            make.size.equalTo(28)
        }
        
        topStackView.snp.makeConstraints { make in
            make.verticalEdges.equalToSuperview().inset(4)
            make.horizontalEdges.equalToSuperview().inset(12)
        }
        
        mainStackView.snp.makeConstraints { make in
            make.top.horizontalEdges.equalToSuperview().inset(4)
            make.bottom.equalToSuperview().inset(16)
        }
        
        mainView.snp.makeConstraints { make in
            make.verticalEdges.equalTo(contentView.safeAreaLayoutGuide).inset(5)
            make.horizontalEdges.equalTo(contentView.safeAreaLayoutGuide).inset(16)
        }
    }
}

extension CarDetailTableViewCell: LocalizeUpdateable {
    func didChangeLanguage() {
        addLabel.text = "add_car".localized()
    }
}
