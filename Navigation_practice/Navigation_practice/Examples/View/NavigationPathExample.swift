//
//  NavigationPathExample.swift
//  Navigation_practice
//
//  Created by 이상유 on 2025-11-23.
//

import SwiftUI

struct NavigationPathExample: View {
    
    @State private var navigationManager = NavigationManager() // Observable 채택으로 @State 가능
    
    var body: some View {
        NavigationStack(path: $navigationManager.path) {
            LazyVGrid(
                columns: [GridItem(), GridItem()],
                spacing: 30
            ) {
                ForEach(Category.allCases) { category in
                    NavigationLink(value: category.value) {
                        categoryItem(category)
                    }
                }
            }
            .navigationDestination(for: OperatorSymbol.self, destination: { symbol in
                DestinationView(navigationManager, symbol)
            })
            
            .navigationDestination(for: PersonState.self, destination: { state in
                DestinationView(navigationManager, state)
            })
            
            .navigationDestination(for: TimeSlotType.self, destination: { slot in
                DestinationView(navigationManager, slot)
            })
            
            .navigationDestination(for: WeatherType.self, destination: { type in
                DestinationView(navigationManager, type)
            })
            
            .navigationTitle("Example 04")
        }
    }
    
    @ViewBuilder
    private func categoryItem(_ category: Category) -> some View {
        ZStack {
            RoundedRectangle(cornerRadius: 10)
                .fill(category.color.opacity(0.5))
                .frame(width: 150, height: 150)
            
            VStack(spacing: 8) {
                Image(systemName: category.icon)
                    .font(.system(size: 40, weight: .bold))
                    .foregroundColor(.white)
                
                Text(category.rawValue)
                    .font(.caption)
                    .foregroundColor(.white)
            }
        }
    }
    
}

#Preview {
    NavigationPathExample()
}
