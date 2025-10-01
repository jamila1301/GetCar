//
//  AccountViewModel.swift
//  GetCar
//
//  Created by Jamila Mahammadli on 30.09.25.
//

import UIKit
import FirebaseAuth

enum AccountCellType {
    case profileDetail(AccountDetailTableViewCell.Item)
    case carDetail
    case settingsDetail(SettingsTableViewCell.Item)
}

struct AccountSection {
    let type: [AccountCellType]
}

final class AccountViewModel {
    
    private(set) var sections: [AccountSection] = []
    private let featureToggleHelper: FeatureToggleHelper
    
    init(featureToggleHelper: FeatureToggleHelper = FirebaseRemoteConfigHelperImpl()) {
        self.featureToggleHelper = featureToggleHelper
        updateLocalizedStrings()
    }
    
    func updateLocalizedStrings() {
        var settingsItems: [AccountCellType] = [
            .settingsDetail(.init(type: .aboutUs, image: .info, detail: "about_us".localized())),
            .settingsDetail(.init(type: .termsOfUse, image: .legal01, detail: "terms".localized())),
            .settingsDetail(.init(type: .privacyNotice, image: .legal02, detail: "privacy".localized())),
            .settingsDetail(.init(type: .appLanguage, image: .legal02, detail: "app_language".localized()))
        ]
        
        if featureToggleHelper.isFeatureEnabled(.contactUs) {
            settingsItems.insert(.settingsDetail(.init(type: .contactUs, image: .sms, detail: "contact_us".localized())), at: 1)
        }
        
        let profileImageURL = Auth.auth().currentUser?.photoURL?.absoluteString
        
        let emailText = Auth.auth().currentUser?.email ?? ""
        
        var registrationDateText = "registration_date".localized()
        if let creationDate = Auth.auth().currentUser?.metadata.creationDate {
            let formatter = DateFormatter()
            formatter.dateFormat = "dd.MM.yyyy"
            let dateString = formatter.string(from: creationDate)
            registrationDateText += " " + dateString
        }
        
        self.sections = [
            .init(type: [.profileDetail(.init(image: profileImageURL, email: emailText, date: registrationDateText))]),
            .init(type: [.carDetail]),
            .init(type: settingsItems)
        ]
    }
}
