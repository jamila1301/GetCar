//
//  BaseTabbar.swift
//  GetCar
//
//  Created by Jamila Mahammadli on 29.09.25.
//

import UIKit

final class BaseTabBar: UITabBarController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        LanguageManager.shared.addLanguageChangeListener { [weak self] in
            self?.didChangeLanguage()
        }
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: false)
    }
    
    private func setupUI() {
        view.backgroundColor = .systemGray6
        
        let tabAppearance = UITabBarAppearance()
        tabAppearance.configureWithOpaqueBackground()
        tabAppearance.backgroundColor = .systemGray6
        tabAppearance.stackedLayoutAppearance.selected.iconColor = .black
        tabAppearance.stackedLayoutAppearance.selected.titleTextAttributes = [.foregroundColor: UIColor.black]
        tabAppearance.stackedLayoutAppearance.normal.iconColor = .darkGrayPrimary
        tabAppearance.stackedLayoutAppearance.normal.titleTextAttributes = [.foregroundColor: UIColor.darkGrayPrimary]
        
        UITabBar.appearance().standardAppearance = tabAppearance
        UITabBar.appearance().scrollEdgeAppearance = tabAppearance
        
        let homeVC = HomeViewController()
        let homeNavVC = UINavigationController(rootViewController: homeVC)
        homeNavVC.tabBarItem = UITabBarItem(
            title: "home".localized(),
            image: .home,
            tag: 0
        )
        
        let chatVC = ChatViewController()
        let chatNavVC = UINavigationController(rootViewController: chatVC)
        chatNavVC.tabBarItem = UITabBarItem(
            title: "chat".localized(),
            image: .message,
            tag: 1
        )
        
        let accountVC = AccountViewController()
        let accountNavVC = UINavigationController(rootViewController: accountVC)
        accountNavVC.tabBarItem = UITabBarItem(
            title: "profile_tab".localized(),
            image: .more,
            tag: 2
        )
        
        setViewControllers([homeNavVC, chatNavVC, accountNavVC], animated: false)
        selectedIndex = 2
    }

}

extension BaseTabBar: LocalizeUpdateable {
    func didChangeLanguage() {
        if let viewControllers = viewControllers {
            viewControllers[0].tabBarItem.title = "home".localized()
            viewControllers[1].tabBarItem.title = "chat".localized()
            viewControllers[2].tabBarItem.title = "profile_tab".localized()
        }
    }
}
