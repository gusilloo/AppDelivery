//
//  Catalogo.swift
//  AppDelivery
//
//  Created by Alumno on 31/10/26.
//

import SwiftUI

@MainActor
@Observable
final class Catalogo {
    var productos: [Producto] = []
    var cargando = false
    var mensajeError: String?
    var sesionVencida = false

    func cargar(token: String) async {
        cargando = true
        mensajeError = nil
        do {
            productos = try await API.productos(token: token)
        } catch APIError.noAutorizado {
            sesionVencida = true          // el token duró 24 h y ya venció
        } catch {
            mensajeError = error.localizedDescription
        }
        cargando = false
    }
}
