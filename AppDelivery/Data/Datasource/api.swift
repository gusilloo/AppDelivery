import Foundation

// MARK: - Modelos de respuesta

struct AuthResponse: Decodable {
    let token: String
    let tokenType: String
    let userId: String
    let email: String
}

// Lo que viene dentro de "payload". Todo es opcional porque la lista mezcla
// perfiles, productos y más; así no falla al leer los que no son productos.
struct ProductoPayload: Decodable {
    let nombre: String?
    let detalle: String?
    let precio: Double?
    let categoria: String?
    let icono: String?
}

struct PayloadAPI: Decodable {
    let tipo: String?
    let nombre: String?
    let detalle: String?
    let precio: Double?
    let categoria: String?
    let icono: String?
    let productos: [ProductoPayload]?
}

struct RegistroAPI: Decodable {
    let id: String
    let payload: PayloadAPI
}

// MARK: - Errores

enum APIError: LocalizedError {
<<<<<<< HEAD
    case urlInvalida, noAutorizado, datosInvalidos, conflicto
    case noEncontrado, solicitudInvalida, servidor(Int)
=======
    case urlInvalida, noAutorizado, datosInvalidos, conflicto, servidor(Int)
>>>>>>> 4ea1f25003dc7817b601dede07f90af6bef9bbe8

    var errorDescription: String? {
        switch self {
        case .urlInvalida: return "URL inválida"
        case .noAutorizado: return "Correo o contraseña incorrectos, o tu sesión venció"
        case .datosInvalidos: return "Correo inválido o contraseña fuera de 8 a 72 caracteres"
        case .conflicto: return "Ese correo ya está registrado"
<<<<<<< HEAD
        case .noEncontrado: return "El registro ya no existe"
        case .solicitudInvalida: return "Los datos enviados no son validos"
=======
>>>>>>> 4ea1f25003dc7817b601dede07f90af6bef9bbe8
        case .servidor(let codigo): return "Error del servidor (\(codigo))"
        }
    }
}

// MARK: - Cliente de la API

enum API {
    static let base = "https://evolucionistadev.com"

    /// Función genérica: arma la petición, la envía y decodifica la respuesta.
    static func peticion<T: Decodable>(_ ruta: String,
                                       metodo: String = "GET",
                                       token: String? = nil,
                                       cuerpo: Data? = nil,
                                       como tipo: T.Type) async throws -> T {
        guard let url = URL(string: base + ruta) else { throw APIError.urlInvalida }

        var request = URLRequest(url: url)
        request.httpMethod = metodo
        if let cuerpo {
            request.httpBody = cuerpo
            request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        }
        if let token {
            request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        }

        let (data, respuesta) = try await URLSession.shared.data(for: request)
        guard let http = respuesta as? HTTPURLResponse else { throw APIError.servidor(0) }

        switch http.statusCode {
        case 200...299: return try JSONDecoder().decode(T.self, from: data)
        case 400: throw APIError.datosInvalidos
        case 401: throw APIError.noAutorizado
        case 409: throw APIError.conflicto
        default: throw APIError.servidor(http.statusCode)
        }
    }

    // MARK: Autenticación

    static func registrar(email: String, password: String) async throws -> AuthResponse {
        let cuerpo = try JSONEncoder().encode(["email": email, "password": password])
        return try await peticion("/api/auth/register", metodo: "POST",
                                  cuerpo: cuerpo, como: AuthResponse.self)
    }

    static func login(email: String, password: String) async throws -> AuthResponse {
        let cuerpo = try JSONEncoder().encode(["email": email, "password": password])
        return try await peticion("/api/auth/login", metodo: "POST",
                                  cuerpo: cuerpo, como: AuthResponse.self)
    }

    // MARK: Perfil (se guarda en /api/data con "tipo": "perfil")

    struct PerfilPayload: Encodable {
        let tipo = "perfil"
        let userId: String
        let nombre: String
        let apellidos: String
        let telefono: String
        let fechaNacimiento: String
    }

    struct RegistroCreado: Decodable { let id: String }

    static func crearPerfil(_ perfil: PerfilPayload, token: String) async throws {
        let cuerpo = try JSONEncoder().encode(perfil)
        _ = try await peticion("/api/data", metodo: "POST", token: token,
                               cuerpo: cuerpo, como: RegistroCreado.self)
    }

}
// MARK: Productos


extension API {
    static func productos(token: String) async throws -> [Producto] {
        let registros = try await peticion("/api/data", token: token, como: [RegistroAPI].self)
        return registros.flatMap { productos(de: $0)}
    }
    
<<<<<<< HEAD
    private static func productos(de registro: RegistroAPI) -> [Producto] {
        let p = registro.payload
        let tipo = p.tipo?.lowercased()

        if tipo == "producto", let nombre = p.nombre, let precio = p.precio {
            return [Producto(id: registro.id, nombre: nombre, detalle: p.detalle ?? "",
                             precio: precio, categoria: p.categoria ?? "",
                             icono: p.icono ?? "fork.knife")]
        }
        if tipo == "menu", let lista = p.productos {
            var resultado: [Producto] = []
            for (indice, item) in lista.enumerated() {
                guard let nombre = item.nombre, let precio = item.precio else { continue }
                resultado.append(Producto(id: "\(registro.id)-\(indice)", nombre: nombre,
                                          detalle: item.detalle ?? "", precio: precio,
                                          categoria: item.categoria ?? "",
                                          icono: item.icono ?? "fork.knife",
                                          editable: false))
=======
    private static func productos (de registro: RegistroAPI) -> [Producto] {
        let p = registro.payload
        
        if p.tipo == "producto", let nombre = p.nombre, let precio = p.precio {
            return [Producto(id: registro.id, nombre: nombre, detalle: p.detalle ?? "", precio: precio, categoria: p.categoria ?? "",
                             icono: p.icono ?? "fork.knife")]
        }
        if p.tipo == "menu", let lista = p.productos {
            var resultado: [Producto] = []
            for (indice, item) in lista.enumerated() {
                guard let nombre = item.nombre, let precio = item.precio else { continue }
                resultado.append(Producto(id: "\(registro.id)-\(indice)", nombre: nombre, detalle: item.detalle ?? "", precio: precio, categoria: item.categoria ?? "", icono: item.icono ?? "fork.knife"))
>>>>>>> 4ea1f25003dc7817b601dede07f90af6bef9bbe8
            }
            return resultado
        }
        return []
    }

    
}

<<<<<<< HEAD
struct ProductoEnvio: Encodable {
    let tipo = "producto"
    let nombre: String
    let detalle: String
    let precio: Double
    let categoria: String
    let icono: String
}


// MARK: - CRUD de productos

extension API {

    static func enviar(_ ruta: String, metodo: String, token: String, cuerpo: Data? = nil) async throws {
        guard let url = URL(string: base + ruta) else { throw APIError.urlInvalida }

        var request = URLRequest(url: url)
        request.httpMethod = metodo
        request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        if let cuerpo {
            request.httpBody = cuerpo
            request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        }

        let (_, respuesta) = try await URLSession.shared.data(for: request)
        guard let http = respuesta as? HTTPURLResponse else { throw APIError.servidor(0) }

        switch http.statusCode {
        case 200...299: return
        case 400: throw APIError.solicitudInvalida
        case 401: throw APIError.noAutorizado
        case 404: throw APIError.noEncontrado
        default: throw APIError.servidor(http.statusCode)
        }
    }

    // CREATE
    static func crearProducto(_ producto: ProductoEnvio, token: String) async throws {
        let cuerpo = try JSONEncoder().encode(producto)
        try await enviar("/api/data", metodo: "POST", token: token, cuerpo: cuerpo)
    }

    // UPDATE (el PUT reemplaza todo el JSON, por eso se envía el producto completo)
    static func actualizarProducto(id: String, _ producto: ProductoEnvio, token: String) async throws {
        let cuerpo = try JSONEncoder().encode(producto)
        try await enviar("/api/data/\(id)", metodo: "PUT", token: token, cuerpo: cuerpo)
    }

    // DELETE
    static func eliminar(id: String, token: String) async throws {
        try await enviar("/api/data/\(id)", metodo: "DELETE", token: token)
    }
}

extension ProductoEnvio {
    static let iniciales: [ProductoEnvio] = [
        ProductoEnvio(nombre: "Hamburguesa clásica", detalle: "Carne, queso, lechuga y tomate",
                      precio: 12.5, categoria: "Hamburguesas", icono: "fork.knife"),
        ProductoEnvio(nombre: "Papas fritas", detalle: "Porción grande con salsas",
                      precio: 6.0, categoria: "Acompañamientos", icono: "takeoutbag.and.cup.and.straw.fill"),
        ProductoEnvio(nombre: "Café americano", detalle: "Café recién hecho",
                      precio: 5.0, categoria: "Bebidas", icono: "cup.and.saucer.fill"),
        ProductoEnvio(nombre: "Torta de chocolate", detalle: "Porción individual",
                      precio: 8.5, categoria: "Postres", icono: "birthday.cake.fill")
    ]
}
=======
>>>>>>> 4ea1f25003dc7817b601dede07f90af6bef9bbe8
