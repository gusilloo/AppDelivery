//
//  InfoDTO.swift
//  appios
//
//  Created by Darwin Robles Lujan on 24/10/26.
//

import Foundation

struct InfoResponseDTO: Codable {
    let infos: [InfoDTO]
}

struct InfoDTO: Codable {
    let nombre: String
    let apellido: String
    let carrera: String

    func toDomain() -> Info {
        Info(id: UUID(), nombre: nombre, apellido: apellido, carrera: carrera)
    }
}
