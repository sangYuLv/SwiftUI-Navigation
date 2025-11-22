//
//  TimeSlotType.swift
//  Navigation_practice
//
//  Created by 이상유 on 2025-11-23.
//


enum TimeSlotType: String, Identifiable, CaseIterable {
    case sunrise = "sunrise"
    case sunset = "sunset"
    
    var id: Self { self }
    var description: String {
        switch self {
        case .sunrise: return "Sunrise"
        case .sunset: return "Sunset"
        }
    }
}