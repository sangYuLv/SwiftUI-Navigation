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
                        IconView(icon: OperatorSymbol.plus.rawValue) // 목적지 뷰
                    } label: {
                        Text("PLUS") // 링크에 표시될 뷰
                    }
                    
                    NavigationLink {
                        IconView(icon: OperatorSymbol.minus.rawValue)
                    } label: {
                        Text("MINUS")
                    }
                    
                    NavigationLink {
                        IconView(icon: OperatorSymbol.divide.rawValue)
                    } label: {
                        Text("DIVIDE")
                    }
                    
                    NavigationLink {
                        IconView(icon: OperatorSymbol.multiply.rawValue)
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

#Preview {
    ViewDestinationExample()
}
