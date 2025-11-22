//
//  WeatherView.swift
//  Navigation_practice
//
//  Created by 이상유 on 2025-11-23.
//

import SwiftUI

struct WeatherView: View {
    
    var weather: WeatherType
    
    var body: some View {
        Image(systemName: weather.rawValue)
            .font(.system(size: 100))
    }
    
}
