//
//  InfoLocalDataSource.swift
//  appios
//
//  Created by Darwin Robles Lujan on 24/10/26.
//

import Foundation

struct InfoLocalDataSource {
    func loadInfos() -> [InfoDTO] {
        guard let url = Bundle.main.url(forResource: "info", withExtension: "json") else {
            print("No se encuentra JSON de info.")
            return []
        }

        do {
            let data = try Data(contentsOf: url)
            let response = try JSONDecoder().decode(InfoResponseDTO.self, from: data)
            return response.infos
        } catch {
            print("Error al decodificar info: \(error)")
            return []
        }
    }
}
