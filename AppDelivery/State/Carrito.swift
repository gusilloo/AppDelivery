//
//  Carrito.swift
//  AppDelivery
//
//  Created by Alumno on 17/10/26.
//
import SwiftUI

struct ItemCarrito: Identifiable {
    let id = UUID()
    let nombre: String
    let precio: Double
    var cantidad: Int
}

@Observable
final class Carrito {
    var items: [ItemCarrito] = []

    var total: Double { items.reduce(0) { $0 + $1.precio * Double($1.cantidad) } }
    var cantidadTotal: Int { items.reduce(0) { $0 + $1.cantidad } }

    func agregar(_ producto: Producto, cantidad: Int) {
        if let i = items.firstIndex(where: { $0.nombre == producto.nombre }) {
            items[i].cantidad += cantidad
        } else {
            items.append(ItemCarrito(nombre: producto.nombre, precio: producto.precio, cantidad: cantidad))
        }
    }

    func vaciar() { items.removeAll() }
}
