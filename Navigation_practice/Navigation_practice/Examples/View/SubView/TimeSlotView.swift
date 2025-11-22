//
//  TimeSlotView.swift
//  Navigation_practice
//
//  Created by 이상유 on 2025-11-23.
//

import SwiftUI

struct TimeSlotView: View {
    
    var timeSlot: TimeSlotType
    
    var body: some View {
        Image(systemName: timeSlot.rawValue)
            .font(.system(size: 100))
    }
    
}
