//
//  OperatorView.swift
//  Navigation_practice
//
//  Created by 이상유 on 2025-11-23.
//

import SwiftUI

struct OperatorView: View {
    
    var operatorType: OperatorSymbol
    
    var body: some View {
        Image(systemName: "\(operatorType.rawValue)")
            .font(.system(size: 60))
    }
    
}
