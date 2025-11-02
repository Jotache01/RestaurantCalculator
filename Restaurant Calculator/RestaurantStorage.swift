//
//  RestaurantStorage.swift
//  Restaurant Calculator
//
//  Created by Jesús Héctor Kuroda Mexia on 03/07/25.
//

import Foundation

enum RestaurantError: Error {
    case notUnique
}

class RestaurantStore: ObservableObject {
    @Published var restaurants: [Restaurant] = []
    private let saveKey = "SavedRestaurants"


    init() {
        load()
    }

    func load() {
        if let data = UserDefaults.standard.data(forKey: saveKey),
           let decoded = try? JSONDecoder().decode([Restaurant].self, from: data) {
            restaurants = decoded
        }
    }

    func save() {
        if let data = try? JSONEncoder().encode(restaurants) {
            UserDefaults.standard.set(data, forKey: saveKey)
        }
    }

    func add(_ restaurant: Restaurant) throws {
        if !restaurants.contains(where: { $0.name.lowercased() == restaurant.name.lowercased() }) {
            restaurants.append(restaurant)
            save()
        } else {
            throw RestaurantError.notUnique
        }
    }

    func update(_ restaurant: Restaurant) {
        if let index = restaurants.firstIndex(where: { $0.name == restaurant.name }) {
            restaurants[index] = restaurant
        } else {
            restaurants.append(restaurant)
        }
        save()
    }
    //DELETE FUNCTION
    func delete(at offsets: IndexSet) {
            restaurants.remove(atOffsets: offsets)
            save() 
        }
}



