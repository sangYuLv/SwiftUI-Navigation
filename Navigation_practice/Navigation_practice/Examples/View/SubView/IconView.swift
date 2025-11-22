//
//  IconView.swift
//  Navigation_practice
//
//  Created by 이상유 on 2025-11-23.
//

import SwiftUI

struct IconView: View {
    
    var icon: String
    
    var body: some View {
        Image(systemName: "\(icon)")
            .font(.system(size: 100))
    }
    
}
