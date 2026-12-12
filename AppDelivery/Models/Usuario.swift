//
//  Usuario.swift
//  AppDelivery
//
//  Created by Alumno on 17/10/26.
//

import SwiftData

@Model
final class Usuario {
    @Attribute(.unique) var email: String
    var nombre: String
    var apellidos: String
    var telefono:  String
    var fechaNacimiento: String
    var password: String
    
    init(email: String, nombre: String, apellidos: String,
         telefono: String, fechaNacimiento: String, password: String){
        self.email = email
        self.nombre = nombre
        self.apellidos = apellidos
        self.telefono = telefono
        self.fechaNacimiento = fechaNacimiento
        self.password = password
    }
    
}
