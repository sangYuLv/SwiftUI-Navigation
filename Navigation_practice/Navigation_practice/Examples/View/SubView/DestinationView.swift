//
//  DestinationView.swift
//  Navigation_practice
//
//  Created by 이상유 on 2025-11-23.
//

import SwiftUI

struct DestinationView: View {
    
    var navigationManager: NavigationManager
    var type: any CategoryType
    
    init(_ manager: NavigationManager, _ type: any CategoryType) {
        self.navigationManager = manager
        self.type = type
    }
    
    var body: some View {
        VStack(spacing: 10) {
            IconView(icon: type.rawValue)
            
            Text("DEPTH: \(navigationManager.path.count)")
                .font(.caption)
            
            NavigationLink("test value destination") {
                DestinationView(navigationManager, OperatorSymbol.plus)
            }
            .font(.caption)
        }
        .toolbarVisibility(.hidden, for: .tabBar)
        .toolbar {
            ToolbarItemGroup(placement: .bottomBar) {
                Button("Home") {
                    navigationManager.moveToRoot()
                }
                
                Button("Back X 2") {
                    navigationManager.popAndPop()
                }
                
                Button("Next") {
                    navigationManager.push(type.next)
                }
            }
        }
    }
    
}

#Preview {
    @Previewable @State var manager = NavigationManager()
    DestinationView(manager, PersonState.dance)
}
