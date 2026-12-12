//
//  ProductoFormView.swift
//  AppDelivery
//
//  Created by Alumno on 28/11/26.
//

import SwiftUI

struct ProductoFormView: View {
    let producto: Producto?                              // nil = crear, con valor = editar
    let onGuardar: (ProductoEnvio) async -> String?      // devuelve un error, o nil si salió bien

    @Environment(\.dismiss) private var dismiss
    @State private var nombre: String
    @State private var detalle: String
    @State private var precio: String
    @State private var categoria: String
    @State private var icono: String
    @State private var guardando = false
    @State private var mensaje: String?

    private let iconos = ["fork.knife", "takeoutbag.and.cup.and.straw.fill",
                          "cup.and.saucer.fill", "birthday.cake.fill"]

    init(producto: Producto? = nil, onGuardar: @escaping (ProductoEnvio) async -> String?) {
        self.producto = producto
        self.onGuardar = onGuardar
        _nombre = State(initialValue: producto?.nombre ?? "")
        _detalle = State(initialValue: producto?.detalle ?? "")
        _precio = State(initialValue: producto.map { String($0.precio) } ?? "")
        _categoria = State(initialValue: producto?.categoria ?? "")
        _icono = State(initialValue: producto?.icono ?? "fork.knife")
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Datos") {
                    TextField("Nombre", text: $nombre)
                    TextField("Descripción", text: $detalle)
                    TextField("Precio", text: $precio)
                        .keyboardType(.decimalPad)
                    TextField("Categoría", text: $categoria)
                }

                Section("Ícono") {
                    Picker("Ícono", selection: $icono) {
                        ForEach(iconos, id: \.self) { nombreIcono in
                            Image(systemName: nombreIcono).tag(nombreIcono)
                        }
                    }
                    .pickerStyle(.segmented)
                }

                if let mensaje {
                    Section {
                        Text(mensaje).foregroundStyle(.red)
                    }
                }
            }
            .navigationTitle(producto == nil ? "Nuevo producto" : "Editar producto")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancelar") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Guardar") { guardar() }
                        .disabled(guardando)
                }
            }
        }
    }

    private func guardar() {
        let textoPrecio = precio.replacingOccurrences(of: ",", with: ".")
        guard !nombre.trimmingCharacters(in: .whitespaces).isEmpty,
              let valor = Double(textoPrecio), valor > 0 else {
            mensaje = "Escribe un nombre y un precio válido"
            return
        }

        guardando = true
        mensaje = nil
        let datos = ProductoEnvio(nombre: nombre, detalle: detalle, precio: valor,
                                  categoria: categoria.isEmpty ? "General" : categoria,
                                  icono: icono)
        Task {
            if let error = await onGuardar(datos) {
                mensaje = error
                guardando = false
            } else {
                dismiss()
            }
        }
    }
}
