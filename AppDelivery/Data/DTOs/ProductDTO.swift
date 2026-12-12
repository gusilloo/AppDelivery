//
//  ProductDTO.swift
//  appios
//
//  Created by Darwin Robles Lujan on 17/10/26.
//

import Foundation

struct ProductResponseDTO: Codable {
    let products: [ProductDTO]
}

struct ProductDTO: Codable {
    let nombre: String
    let detalle: String
    let precio: Double
    let categoria: String
    

    func toDomain() -> Product {
        Product(id: UUID(), nombre: nombre, detalle: detalle, precio: precio, categoria: categoria)
    }
}
