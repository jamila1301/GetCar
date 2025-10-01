//
//  FirebaseRemoteConfigHelper.swift
//  GetCar
//
//  Created by Jamila Mahammadli on 30.09.25.
//

import Foundation
import FirebaseRemoteConfig

enum FirebaseRemoteConfigKey: String {
    case contactUs = "contactUs"
}

protocol FirebaseRemoteConfigHelper {
    func fetchConfigs()
}

protocol FeatureToggleHelper {
    func isFeatureEnabled(_ key: FirebaseRemoteConfigKey) -> Bool
}

final class FirebaseRemoteConfigHelperImpl: FirebaseRemoteConfigHelper, FeatureToggleHelper {
        
    func fetchConfigs() {
        let remoteConfig = RemoteConfig.remoteConfig()
        
        let configSettings = RemoteConfigSettings()
        configSettings.minimumFetchInterval = 0
        remoteConfig.configSettings = configSettings
        
        remoteConfig.fetchAndActivate { activateStatus, error in
            if let error {
                print(error.localizedDescription)
                return
            }
            if activateStatus == .successFetchedFromRemote || activateStatus == .successFetchedFromRemote {
            }
        }
    }
    
    func isFeatureEnabled(_ key: FirebaseRemoteConfigKey) -> Bool {
        let remoteConfig = RemoteConfig.remoteConfig()
        
        return remoteConfig[key.rawValue].boolValue
    }
    
    
}

