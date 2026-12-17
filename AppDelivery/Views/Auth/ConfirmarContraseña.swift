//
//  ConfirmarContraseña.swift
//  AppDelivery
//
//  Created by Alumno on 26/09/26.
//
import SwiftUI
import SwiftData

struct ConfirmarContraseña: View {
    @Bindable var form: FormularioRegistro
    @Environment(Sesion.self) private var sesion
    @State private var cargando = false
    @State private var mensajeError: String?

    var body: some View {
        ZStack {
            Color.secundary2.ignoresSafeArea()

            VStack(spacing: 0) {
                Text("Crea tu contraseña")
                    .foregroundStyle(.white)
                    .bold()
                    .font(.system(size: 30))
                    .frame(maxWidth: .infinity)
                    .frame(height: 150)

                VStack(spacing: 20) {
                    CampoFormulario(titulo: "Contraseña", placeholder: "Mínimo 8 caracteres",
                                    texto: $form.password, esSeguro: true)
                    CampoFormulario(titulo: "Confirmar contraseña", placeholder: "Repite la misma contraseña",
                                    texto: $form.confirmar, esSeguro: true)

                    if let mensajeError {
                        Text(mensajeError)
                            .font(.footnote)
                            .foregroundStyle(.red)
                    }

                    Button {
                        cargando = true
                        Task {
                            mensajeError = await sesion.registrar(form)
                            cargando = false
                        }
                    } label: {
                        Text(cargando ? "Creando cuenta..." : "Crear una nueva cuenta")
                            .font(.headline)
                            .foregroundStyle(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.secundary)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                    .disabled(cargando)
                    .padding(.top, 10)
                }
                .padding(.top, 40)
                .padding(.horizontal, 24)
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
                .background(
                    Color.white.clipShape(
                        UnevenRoundedRectangle(topLeadingRadius: 30, topTrailingRadius: 30)
                    )
                )
                .ignoresSafeArea(edges: .bottom)
            }
        }
    }
}

#Preview {
    ConfirmarContraseña(form: FormularioRegistro())
        .environment(Sesion())
        .modelContainer(for: Usuario.self, inMemory: true)
}
