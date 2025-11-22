//
//  ValueDestinationExampleFor.swift
//  Navigation_practice
//
//  Created by 이상유 on 2025-11-23.
//

import SwiftUI

struct ValueDestinationExampleFor: View {
    
    var body: some View {
        NavigationStack {
            List {
                Section(header: Text("Weather")) {
                    ForEach(WeatherType.allCases) { weather in
                        NavigationLink(weather.description, value: weather)
                    }
                }
                
                Section(header: Text("Time Slot")) {
                    ForEach(TimeSlotType.allCases) { slot in
                        NavigationLink(slot.description, value: slot)
                    }
                }
            }
            .navigationDestination(for: WeatherType.self) { weather in
                WeatherView(weather: weather)
            }
            .navigationDestination(for: TimeSlotType.self) { slot in
                TimeSlotView(timeSlot: slot)
            }
            .navigationTitle("Example 02")
        }
    }
    
}

// MARK: - Weather

struct WeatherView: View {
    
    var weather: WeatherType
    
    var body: some View {
        Image(systemName: weather.rawValue)
            .font(.system(size: 100))
    }
    
}

enum WeatherType: String, Identifiable, CaseIterable {
    case sunny = "sun.max"
    case cloudy = "cloud"
    case rainy = "cloud.rain"
    case snowy = "cloud.snow"
    
    var id: Self { self }
    var description: String {
        switch self {
        case .sunny: return "Sunny"
        case .cloudy: return "Cloudy"
        case .rainy: return "Rainy"
        case .snowy: return "Snowy"
        }
    }
    
}

// MARK: - TimeSlot

struct TimeSlotView: View {
    
    var timeSlot: TimeSlotType
    
    var body: some View {
        Image(systemName: timeSlot.rawValue)
            .font(.system(size: 100))
    }
    
}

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

#Preview {
    ValueDestinationExampleFor()
}
