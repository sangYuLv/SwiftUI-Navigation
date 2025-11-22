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
                IconView(icon: weather.rawValue)
            }
            .navigationDestination(for: TimeSlotType.self) { slot in
                IconView(icon: slot.rawValue)
            }
            .navigationTitle("Example 02")
        }
    }
    
}

#Preview {
    ValueDestinationExampleFor()
}
