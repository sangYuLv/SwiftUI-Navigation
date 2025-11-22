//
//  WeatherType.swift
//  Navigation_practice
//
//  Created by 이상유 on 2025-11-23.
//

enum WeatherType: String, Identifiable, CaseIterable, CategoryType {
    
    case sunny = "sun.max"
    case cloudy = "cloud"
    case rainy = "cloud.rain"
    case snowy = "cloud.snow"
    
    var id: Self { self }
    
    var description: String {
        switch self {
        case .sunny:
            return "Sunny"
        case .cloudy:
            return "Cloudy"
        case .rainy: 
            return "Rainy"
        case .snowy:
            return "Snowy"
        }
    }
    
    var next: WeatherType {
        switch self {
        case .sunny:
            return .cloudy
        case .cloudy:
            return .rainy
        case .rainy:
            return .snowy
        case .snowy:
            return .sunny
        }
    }
    
}
