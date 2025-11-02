//
//  ContentView.swift
//  Restaurant Calculator
//
//  Created by Jesús Héctor Kuroda Mexia on 03/07/25.
//
import SwiftUI

struct ContentView: View {
    @StateObject var store = RestaurantStore()
    @State private var selectedRestaurant: Restaurant?
    @State private var people = ""
    @State private var tip = ""
    @State private var total: Double?
    @State private var inputValue: String = ""
    @State private var isPriceOnly: Bool = false
    @State private var errorMessage: String? = nil

    // Filtra los restaurantes según lo que escribes
    var filteredRestaurants: [Restaurant] {
        if inputValue.isEmpty { return [] }
        return store.restaurants.filter {
            $0.name.lowercased().contains(inputValue.lowercased())
        }
    }

    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Restaurante")) {
                    TextField("Escribe nombre o precio", text: $inputValue)
                        .onChange(of: inputValue) { oldValue, newValue in
                            if let _ = Double(newValue) {
                                isPriceOnly = true
                                
                            } else {
                                isPriceOnly = false
                            }
                        }
                        .keyboardType(.default)

                    if isPriceOnly {
                        Text("Se detectó un precio: $\(inputValue)")
                            .foregroundColor(.green)
                    } else if !inputValue.isEmpty {
                        Text("Restaurante: \(inputValue)")
                            .foregroundColor(.blue)
                        
                        // Lista de sugerencias
                        List(filteredRestaurants, id: \.id) { restaurant in
                            Text(restaurant.name)
                                .onTapGesture {
                                    selectedRestaurant = restaurant
                                    inputValue = restaurant.name
                                }
                        }
                        .frame(height: filteredRestaurants.isEmpty ? 0 : 150)
                    }
                }

                Section(header: Text("Personas")) {
                    TextField("¿Cuántas personas?", text: $people)
                        .keyboardType(.numberPad)
                }

                Section(header: Text("Propina (ej. 0.15)")) {
                    TextField("Propina", text: $tip)
                        .keyboardType(.decimalPad)
                }

                Section {
                    Button("Calcular cuenta") {
                        if let peopleInt = Int(people),
                           let tipDouble = Double(tip) {
                            
                            let cost: Double
                            if let restaurant = selectedRestaurant {
                                cost = restaurant.averageCost
                            } else if let price = Double(inputValue) {
                                cost = price
                            } else {
                                errorMessage = "There is no cost input"  
                                return
                            }

                            total = Calculator.real_bill(
                                for: peopleInt,
                                averageCost: cost,
                                tip: tipDouble
                            )
                        }
                    }
                    
                    if let errorMessage {
                        Text(errorMessage)
                            .font(.title2)
                            .foregroundColor(.red)
                            .padding(.top)
                    }

                    if let total = total {
                        Text("La cuenta es aproximadamente $\(Int(total)) MXN")
                            .font(.title2)
                            .foregroundColor(.green)
                            .padding(.top)
                    }
                }

                Section {
                    NavigationLink("Administrar Restaurantes") {
                        ManageRestaurantsView(store: store)
                    }
                }
            }
            .navigationTitle("Cuenta Rápida")
        }
    }
};struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        Group {
            ContentView(store: RestaurantStore())
            ContentView()
        }
    }
}

