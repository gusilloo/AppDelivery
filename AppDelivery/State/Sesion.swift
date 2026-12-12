//
//  Sesion.swift
//  AppDelivery
//
//  Created by Alumno on 17/10/26.
//
import SwiftUI

@MainActor
@Observable
final class Sesion {
    var token: String? = UserDefaults.standard.string(forKey: "token")
    var email: String = UserDefaults.standard.string(forKey: "email") ?? ""
<<<<<<< HEAD
    var esAdmin: Bool { email.lowercased() == Admin.email }
=======
>>>>>>> 4ea1f25003dc7817b601dede07f90af6bef9bbe8

    /// Devuelve un mensaje de error, o nil si todo salió bien.
    func login(email: String, password: String) async -> String? {
        let correo = email.lowercased().trimmingCharacters(in: .whitespaces)
        guard !correo.isEmpty, !password.isEmpty else {
            return "Completa tu correo y contraseña"
        }
        do {
            let respuesta = try await API.login(email: correo, password: password)
            guardar(respuesta)
            return nil
        } catch {
            return error.localizedDescription
        }
    }

    func registrar(_ form: FormularioRegistro) async -> String? {
        let correo = form.email.lowercased().trimmingCharacters(in: .whitespaces)

        guard !form.nombre.isEmpty, correo.contains("@") else {
            return "Completa tu nombre y un correo válido"
        }
        guard (8...72).contains(form.password.count) else {
            return "La contraseña debe tener entre 8 y 72 caracteres"
        }
        guard form.password == form.confirmar else {
            return "Las contraseñas no coinciden"
        }

        do {
            let respuesta = try await API.registrar(email: correo, password: form.password)

            // Guardamos el perfil en la API (si falla, el registro igual sigue válido)
            let perfil = API.PerfilPayload(userId: respuesta.userId, nombre: form.nombre,
                                           apellidos: form.apellidos, telefono: form.telefono,
                                           fechaNacimiento: form.fechaNacimiento)
            try? await API.crearPerfil(perfil, token: respuesta.token)

            form.password = ""
            form.confirmar = ""
            guardar(respuesta)
            return nil
        } catch {
            return error.localizedDescription
        }
    }

    func cerrar() {
        token = nil
        email = ""
        UserDefaults.standard.removeObject(forKey: "token")
        UserDefaults.standard.removeObject(forKey: "email")
    }

    private func guardar(_ respuesta: AuthResponse) {
        UserDefaults.standard.set(respuesta.token, forKey: "token")
        UserDefaults.standard.set(respuesta.email, forKey: "email")
        token = respuesta.token
        email = respuesta.email
    }
}
