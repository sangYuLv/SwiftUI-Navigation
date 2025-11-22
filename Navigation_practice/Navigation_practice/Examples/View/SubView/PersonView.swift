//
//  PersonView.swift
//  Navigation_practice
//
//  Created by 이상유 on 2025-11-23.
//

import SwiftUI

struct PersonView: View {
    
    var person: PersonState
    
    var body: some View {
        Image(systemName: person.rawValue)
            .font(.system(size: 100))
    }
    
}
