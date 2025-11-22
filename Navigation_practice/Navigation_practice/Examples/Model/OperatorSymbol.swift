//
//  OperatorSymbol.swift
//  Navigation_practice
//
//  Created by 이상유 on 2025-11-23.
//

enum OperatorSymbol: String, CategoryType {
    
    case plus = "plus.circle"
    case minus = "minus.circle"
    case divide = "divide.circle"
    case multiply = "multiply.circle"
    
    var next: OperatorSymbol {
        switch self {
        case .plus:
            return .minus
        case .minus:
            return .divide
        case .divide:
            return .multiply
        case .multiply:
            return .plus
        }
    }
    
}
