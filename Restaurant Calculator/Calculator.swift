//
//  Restaurant_CalculatorApp.swift
//  Restaurant Calculator
//
//  Created by Jesús Héctor Kuroda Mexia on 03/07/25.

import SwiftUI
import Foundation

@main
struct Restaurant_CalculatorApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct Calculator {
    static func real_bill(for people: Int, averageCost: Double, tip: Double) -> Double{
        let estimatedPlates = Double(people) * 1.2
        let subtotal = estimatedPlates * averageCost
        let totalbill = subtotal + (subtotal * tip)
        return ceil(totalbill)
    }
}



