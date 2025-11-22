//
//  NavigationManager.swift
//  Navigation_practice
//
//  Created by 이상유 on 2025-11-23.
//

import SwiftUI

@Observable
final class NavigationManager {
    
    var path = NavigationPath()
    
    func push(_ element: any Hashable) {
        path.append(element)
    }
    
    func popAndPop() {
        if path.count < 2 { return }
        path.removeLast(2)
    }
    
    func moveToRoot() {
        path.removeLast(path.count)
    }
    
}
