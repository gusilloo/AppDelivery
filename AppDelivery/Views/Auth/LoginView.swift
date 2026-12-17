//
//  LoginView.swift
//  AppDelivery
//
//  Created by Alumno on 19/09/26.
//
import SwiftUI
import SwiftData

struct LoginView: View {
    @Environment(Sesion.self) private var sesion
    @State private var cargando = false
    @State private var email = ""
    @State private var contraseña = ""
    @State private var mensajeError: String?

    var body: some View {
        ZStack {
            Color.secundary2.ignoresSafeArea()

            VStack(spacing: 0) {
                Text("Inicia Sesión")
                    .foregroundStyle(.white)
                    .bold()
                    .font(.system(size: 30))
                    .frame(maxWidth: .infinity)
                    .frame(height: 150)

                VStack(spacing: 20) {
                    CampoFormulario(titulo: "Correo electrónico", placeholder: "ejemplo@correo.com",
                                    texto: $email, teclado: .emailAddress)
                    CampoFormulario(titulo: "Contraseña", placeholder: "Escribe tu contraseña",
                                    texto: $contraseña, esSeguro: true)

                    if let mensajeError {
                        Text(mensajeError)
                            .font(.footnote)
                            .foregroundStyle(.red)
                    }

                    Button {
                        cargando = true
                        Task {
                            mensajeError = await sesion.login(email: email, password: contraseña)
                            cargando = false
                        }
                    } label: {
                        Text(cargando ? "Ingresando..." : "Iniciar Sesión")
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
    LoginView()
        .environment(Sesion())
        .modelContainer(for: Usuario.self, inMemory: true)
}
