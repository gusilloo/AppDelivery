//
//  AppDeliveryApp.swift
//  AppDelivery
//
//  Created by Alumno on 12/09/26.
//

import SwiftUI
import SwiftData

@main
struct AppDeliveryApp: App {
    @State private var sesion = Sesion()
    @State private var carrito = Carrito()
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(sesion)
                .environment(carrito)
        }
        .modelContainer(for: [Usuario.self, Pedido.self])
    }
}
