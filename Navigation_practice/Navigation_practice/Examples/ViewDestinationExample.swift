//
//  ViewDestinationExample.swift
//  Navigation_practice
//
//  Created by 이상유 on 2025-11-23.
//

import SwiftUI

struct ViewDestinationExample: View {
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 15) {
                Group {
                    NavigationLink {
                        OperatorView(operatorType: .plus) // 목적지 뷰
                    } label: {
                        Text("PLUS") // 링크에 표시될 뷰
                    }
                    
                    NavigationLink {
                        OperatorView(operatorType: .minus)
                    } label: {
                        Text("MINUS")
                    }
                    
                    NavigationLink {
                        OperatorView(operatorType: .divide)
                    } label: {
                        Text("DIVIDE")
                    }
                    
                    NavigationLink {
                        OperatorView(operatorType: .multiply)
                    } label: {
                        Text("MULTIPLY")
                    }
                }
                .padding(8)
                .background(Color(.black))
                .foregroundStyle(.gray)
                .clipShape(RoundedRectangle(cornerRadius: 12))
                .navigationTitle("Example 01")
            }
        }
    }
    
}

struct OperatorView: View {
    
    var operatorType: OperatorSymbol
    
    var body: some View {
        Image(systemName: "\(operatorType.rawValue)")
            .font(.system(size: 60))
    }
    
}

enum OperatorSymbol: String {
    case plus = "plus.circle"
    case minus = "minus.circle"
    case divide = "divide.circle"
    case multiply = "multiply.circle"
}

#Preview {
    ViewDestinationExample()
}
