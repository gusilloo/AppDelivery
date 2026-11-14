//
//  Product.swift
//  appios
//
//  Created by Darwin Robles Lujan on 17/10/26.
//

import Foundation

struct Product: Identifiable, Equatable {
    let id: UUID
    let nombre: String
    let detalle: String
    let precio: Double
    let categoria: String
}
