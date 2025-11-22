//
//  PersonState.swift
//  Navigation_practice
//
//  Created by 이상유 on 2025-11-23.
//

enum PersonState: String, CategoryType {
    
    case run = "figure.run"
    case dance = "figure.dance"
    
    var description: String {
        switch self {
        case .run: return "RUN"
        case .dance: return "DANCE"
        }
    }
    
    var next: PersonState {
        
        switch self {
        case .run:
            return .dance
        case .dance:
            return .run
        }
    }
    
}
