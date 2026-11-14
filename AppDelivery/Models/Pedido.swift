//
//  Pedido.swift
//  AppDelivery
//
//  Created by Alumno on 17/10/26.
//

// Pedido.swift
import SwiftData
import Foundation

@Model
final class Pedido {
    var fecha: Date
    var total: Double
    var estado: String
    var usuarioEmail: String
    @Relationship(deleteRule: .cascade) var items: [ItemPedido] = []

    init(usuarioEmail: String, total: Double) {
        self.fecha = .now
        self.total = total
        self.estado = "En preparación"
        self.usuarioEmail = usuarioEmail
    }
}

@Model
final class ItemPedido {
    var nombre: String
    var precio: Double
    var cantidad: Int

    init(nombre: String, precio: Double, cantidad: Int) {
        self.nombre = nombre
        self.precio = precio
        self.cantidad = cantidad
    }
}
