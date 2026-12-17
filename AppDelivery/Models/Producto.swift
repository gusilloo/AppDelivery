//
//  Producto.swift
//  AppDelivery
//
//  Created by Alumno on 17/10/26.
//

// Producto.swift
import Foundation

struct Producto: Identifiable, Hashable {
    let id: String
    let nombre: String
    let detalle: String
    let precio: Double
    let categoria: String
    let icono: String
    var editable = true
}
