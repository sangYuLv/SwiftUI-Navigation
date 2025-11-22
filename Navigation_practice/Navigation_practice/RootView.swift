//
//  RootView.swift
//  Navigation_practice
//
//  Created by 이상유 on 2025-11-23.
//

import SwiftUI

struct RootView: View {
    
    var body: some View {
        TabView {
            Tab("EX01", systemImage: "1.circle") {
                ViewDestinationExample()
            }
            
            Tab("EX02", systemImage: "2.circle") {
                ValueDestinationExampleFor()
            }
            
            Tab("EX03", systemImage: "3.circle") {
                ValueDestinationExampleItem()
            }
            
            Tab("EX04", systemImage: "4.circle") {
                NavigationPathExample()
            }
        }
    }
    
}

#Preview {
    RootView()
}
