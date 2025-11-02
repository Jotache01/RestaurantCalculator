
//
//  ManageRestaurantsView.swift.swift
//  Restaurant Calculator
//
//  Created by Jesús Héctor Kuroda Mexia on 03/07/25.
//

import SwiftUI

struct ManageRestaurantsView: View {
    @ObservedObject var store: RestaurantStore
    @State private var name = ""
    @State private var cost = ""
    @State private var showAlert = false
    @State private var duplicateRestaurant: Restaurant? = nil
    @State private var message = ""

    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Añadir nuevo")) {
                    TextField("Nombre", text: $name)
                    TextField("Costo promedio", text: $cost)
                        .keyboardType(.decimalPad)

                    Button("Guardar") {
                        if let avg = Double(cost), !name.isEmpty {
                            let new = Restaurant(name: name.lowercased(), averageCost: avg)
                            do {
                                try store.add(new)
                                message = "Restaurante agregado exitosamente."
                                name = ""
                                cost = ""
                            } catch RestaurantError.notUnique {
                                duplicateRestaurant = new
                                showAlert = true
                            } catch {
                                message = "Ocurrió un error inesperado."
                                DispatchQueue.main.asyncAfter(deadline: .now() + 5) {
                                    self.message = ""
                                }
                            }
                        }
                    }
                    .alert("Nombre ya registrado", isPresented: $showAlert) {
                        Button("Actualizar") {
                            if let restaurant = duplicateRestaurant {
                                store.update(restaurant)
                                name = ""
                                cost = ""
                            }
                        }
                        Button("Cancelar", role: .cancel) { }
                    } message: {
                        Text("Ese nombre ya está en uso. ¿Quieres actualizar la información existente?")
                    }

                    if !message.isEmpty {
                        Text(message)
                            .foregroundColor(.blue)
                            .padding(.top, 5)
                    }
                }

                Section(header: Text("Existentes")) {
                    if store.restaurants.isEmpty {
                        Text("No tienes ninguno aún")
                            .italic()
                            .frame(maxWidth: .infinity, alignment: .center)
                    } else {
                        ForEach(store.restaurants) { restaurant in
                            VStack(alignment: .leading) {
                                Text(restaurant.name)
                                Text("Promedio: $\(Int(restaurant.averageCost))")
                                    .font(.caption)
                            }
                        }
                        .onDelete(perform: store.delete)
                    }
                }
            }
            .navigationTitle("Restaurantes")
            .toolbar {
                EditButton()
            }
        }
    }
}


