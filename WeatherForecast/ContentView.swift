//
//  ContentView.swift
//  WeatherForecast
//
//  Created by 한상욱 on 8/3/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack {
                
                
                DayForecast(
                    day: "Mon", high: 70, low: 50, isRainy: false
                )
                DayForecast(
                    day: "Tue", high: 60, low: 40, isRainy: true
                )
                DayForecast(
                    day: "Wed", high: 70, low: 50, isRainy: false
                )
                DayForecast(
                    day: "Thu", high: 60, low: 40, isRainy: true
                )
                DayForecast(
                    day: "Fri", high: 70, low: 50, isRainy: false
                )
                DayForecast(
                    day: "Sat", high: 60, low: 40, isRainy: true
                )
                DayForecast(
                    day: "Sun", high: 70, low: 50, isRainy: false
                )
                
            }
        }
    }
}

#Preview {
    ContentView()
}

struct DayForecast: View {
    let day : String
    let high: Int
    let low: Int
    let isRainy : Bool
    
    var iconName : String {
        if isRainy {
            return "cloud.rain.fill"
        } else {
            return "sun.max.fill"
        }
    }
    
    var iconColor : Color {
        if isRainy {
            return Color.blue
        } else {
            return Color.yellow
        }
    }
    
    var body: some View {
        VStack {
            Text(day)
                .font(.headline)
            
            Image(systemName: iconName)
                .foregroundStyle(iconColor)
                .font(.largeTitle)
                .padding(5)
            
            Text("High: \(high)")
                .fontWeight(.semibold)
            
            Text("Low: \(low)")
                .fontWeight(.medium)
                .foregroundStyle(.secondary)
        }
        .padding()
    }
}
