//
//  ValueDestinationExampleItem.swift
//  Navigation_practice
//
//  Created by 이상유 on 2025-11-23.
//

import SwiftUI

struct ValueDestinationExampleItem: View {
    
    @State private var person: PersonState?
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 15) {
                Text("Current state: \(person?.rawValue ?? "None")")
                    .bold()
                customButton(with: .run)
                customButton(with: .dance)
            }
            .navigationDestination(item: $person) { state in
                IconView(icon: state.rawValue)
            }
            .navigationTitle("Example 03")
        }
    }
    
    @ViewBuilder
    private func customButton(with state: PersonState) -> some View {
        Button {
            person = state
        } label: {
            Text(state.description)
                .padding(8)
        }
        .foregroundStyle(.white)
        .background(Color(.gray))
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
    
}

#Preview {
    ValueDestinationExampleItem()
}
