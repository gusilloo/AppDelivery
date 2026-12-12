//
//  ProductLocalDataSource.swift
//  appios
//
//  Created by Darwin Robles Lujan on 17/10/26.
//

import Foundation

struct ProductLocalDataSource {
    func loadProducts() -> [ProductDTO] {
        guard let url = Bundle.main.url(forResource: "datos", withExtension: "json") else {
            print("No se encuentra JSON de productos.")
            return []
        }

        do {
            let data = try Data(contentsOf: url)
            let response = try JSONDecoder().decode(ProductResponseDTO.self, from: data)
            return response.products
        } catch {
            print("Error al decodificar productos: \(error)")
            return []
        }
    }
}
