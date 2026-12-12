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
<<<<<<< HEAD
    
    func cambiarCantidad(_ item: ItemCarrito, por delta: Int) {
        guard let i = items.firstIndex(where: { $0.id == item.id }) else { return }
        items[i].cantidad += delta
        if items[i].cantidad <= 0 { items.remove(at: i) }
    }

    func quitar(at offsets: IndexSet) {
        items.remove(atOffsets: offsets)
    }
=======
>>>>>>> 4ea1f25003dc7817b601dede07f90af6bef9bbe8
}
