//
//  FormularioRegistro.swift
//  AppDelivery
//
//  Created by Alumno on 17/10/26.
//

import SwiftUI

@Observable
final class FormularioRegistro {
    var nombre = ""
    var apellidos = ""
    var email = ""
    var telefono = ""
    var dia = ""
    var mes = ""
    var anio = ""
    var password = ""
    var confirmar = ""

    var fechaNacimiento: String { "\(anio)-\(mes)-\(dia)" }

}
