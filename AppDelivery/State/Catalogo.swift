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
<<<<<<< HEAD
    var errorAccion: String?
    var sesionVencida = false

    private var tokenAdmin: String?

    // MARK: Token del menú compartido

    /// El admin usa su propio token; los demás usuarios usan el del admin.
    private func tokenCatalogo(_ sesion: Sesion) async throws -> String {
        if sesion.esAdmin, let token = sesion.token { return token }
        if let tokenAdmin { return tokenAdmin }
        let respuesta = try await entrarComoAdmin()
        tokenAdmin = respuesta.token
        return respuesta.token
    }

    private func entrarComoAdmin() async throws -> AuthResponse {
        do {
            return try await API.login(email: Admin.email, password: Admin.password)
        } catch APIError.noAutorizado {
            // Primera vez: la cuenta no existe, se crea con el menú inicial
            let respuesta = try await API.registrar(email: Admin.email, password: Admin.password)
            for producto in ProductoEnvio.iniciales {
                try? await API.crearProducto(producto, token: respuesta.token)
            }
            return respuesta
        }
    }

    /// Ejecuta la operación con el token del menú; si el del admin venció, lo renueva una vez.
    private func conToken<T>(_ sesion: Sesion,
                             _ operacion: (String) async throws -> T) async throws -> T {
        let token = try await tokenCatalogo(sesion)
        do {
            return try await operacion(token)
        } catch APIError.noAutorizado where !sesion.esAdmin {
            tokenAdmin = nil
            return try await operacion(try await tokenCatalogo(sesion))
        }
    }

    // MARK: CRUD

    // READ
    func cargar(sesion: Sesion) async {
        cargando = true
        mensajeError = nil
        do {
            productos = try await conToken(sesion) { try await API.productos(token: $0) }
        } catch APIError.noAutorizado where sesion.esAdmin {
            sesionVencida = true
=======
    var sesionVencida = false

    func cargar(token: String) async {
        cargando = true
        mensajeError = nil
        do {
            productos = try await API.productos(token: token)
        } catch APIError.noAutorizado {
            sesionVencida = true          // el token duró 24 h y ya venció
>>>>>>> 4ea1f25003dc7817b601dede07f90af6bef9bbe8
        } catch {
            mensajeError = error.localizedDescription
        }
        cargando = false
    }
<<<<<<< HEAD

    // CREATE: devuelve un mensaje de error, o nil si salió bien
    func crear(_ datos: ProductoEnvio, sesion: Sesion) async -> String? {
        await ejecutar(sesion: sesion) { try await API.crearProducto(datos, token: $0) }
    }

    // UPDATE
    func actualizar(_ producto: Producto, con datos: ProductoEnvio, sesion: Sesion) async -> String? {
        await ejecutar(sesion: sesion) {
            try await API.actualizarProducto(id: producto.id, datos, token: $0)
        }
    }

    // DELETE
    func eliminar(_ producto: Producto, sesion: Sesion) async {
        errorAccion = await ejecutar(sesion: sesion) {
            try await API.eliminar(id: producto.id, token: $0)
        }
    }

    private func ejecutar(sesion: Sesion,
                          _ accion: (String) async throws -> Void) async -> String? {
        do {
            try await conToken(sesion, accion)
            await cargar(sesion: sesion)
            return nil
        } catch APIError.noAutorizado where sesion.esAdmin {
            sesionVencida = true
            return APIError.noAutorizado.localizedDescription
        } catch {
            return error.localizedDescription
        }
    }
=======
>>>>>>> 4ea1f25003dc7817b601dede07f90af6bef9bbe8
}
