//
//  Category.swift
//  Navigation_practice
//
//  Created by 이상유 on 2025-11-23.
//

import SwiftUI

protocol CategoryType: Hashable {
    var next: Self { get }
    var rawValue: String { get }
}

enum Category: String, Identifiable, CaseIterable {
    
    case operatorType = "OPERATOR"
    case personState = "PERSON_STATE"
    case timeSlotType = "TIME_SLOT_TYPE"
    case weatherType = "WEATHER_TYPE"
    
    var id: Self { self }
    
    var icon: String {
        switch self {
        case .operatorType:
            return "number"
        case .personState:
            return "person.fill"
        case .timeSlotType:
            return "clock.fill"
        case .weatherType:
            return "cloud.fill"
        }
    }
    
    var color: Color {
        switch self {
        case .operatorType:
            return .blue
        case .personState:
            return .red
        case .timeSlotType:
            return .yellow
        case .weatherType:
            return .green
        }
    }
    
    var value: any Hashable {
        switch self {
        case .operatorType:
            return OperatorSymbol.plus
        case .personState:
            return PersonState.run
        case .timeSlotType:
            return TimeSlotType.sunrise
        case .weatherType:
            return WeatherType.sunny
        }
    }
    
}
