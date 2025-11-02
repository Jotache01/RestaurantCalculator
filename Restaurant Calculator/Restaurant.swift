//
//  Restaurant.swift
//  Restaurant Calculator
//
//  Created by Jesús Héctor Kuroda Mexia on 03/07/25.
//
import Foundation

struct Restaurant: Identifiable, Codable, Equatable, Hashable {
    var id = UUID()
    var name: String
    var averageCost: Double
}
