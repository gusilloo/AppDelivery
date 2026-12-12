//
//  RegisterView.swift
//  AppDelivery
//
//  Created by Alumno on 19/09/26.
//
import SwiftUI

struct RegisterView: View {
    @Bindable var form: FormularioRegistro

    var body: some View {
        ZStack {
            Color.secundary2.ignoresSafeArea()

            VStack(spacing: 0) {

                // PARTE AMARILLA
                VStack {
                    Text("Crea una nueva cuenta")
                        .foregroundStyle(.white)
                        .bold()
                        .font(.system(size: 30))
                }
                .frame(maxWidth: .infinity)
                .frame(height: 150)

                // PARTE BLANCA (formulario)
                ScrollView {
                    VStack(spacing: 20) {
                        CampoFormulario(titulo: "Nombre", placeholder: "Ingresa tu nombre",
                                        texto: $form.nombre)
                        CampoFormulario(titulo: "Apellidos", placeholder: "Ingresa tus apellidos",
                                        texto: $form.apellidos)
                        CampoFormulario(titulo: "Correo electrónico", placeholder: "ejemplo@correo.com",
                                        texto: $form.email, teclado: .emailAddress)
                        CampoFormulario(titulo: "Número de teléfono", placeholder: "Mínimo 9 dígitos",
                                        texto: $form.telefono, teclado: .phonePad)

                        // Fecha de nacimiento
                        VStack(alignment: .leading, spacing: 6) {
                            Text("Fecha de nacimiento")
                                .font(.subheadline)
                                .foregroundStyle(.black)

                            HStack(spacing: 8) {
                                TextField("DD", text: $form.dia)
                                    .keyboardType(.numberPad)
                                    .multilineTextAlignment(.center)
                                    .onChange(of: form.dia) { _, nuevo in
                                        form.dia = String(nuevo.prefix(2).filter { $0.isNumber })
                                    }

                                Text("/")
                                    .foregroundStyle(.gray)

                                TextField("MM", text: $form.mes)
                                    .keyboardType(.numberPad)
                                    .multilineTextAlignment(.center)
                                    .onChange(of: form.mes) { _, nuevo in
                                        form.mes = String(nuevo.prefix(2).filter { $0.isNumber })
                                    }

                                Text("/")
                                    .foregroundStyle(.gray)

                                TextField("AAAA", text: $form.anio)
                                    .keyboardType(.numberPad)
                                    .multilineTextAlignment(.center)
                                    .onChange(of: form.anio) { _, nuevo in
                                        form.anio = String(nuevo.prefix(4).filter { $0.isNumber })
                                    }
                            }
                            .padding()
                            .background(Color(.systemGray6))
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                        }

                        // Botón continuar
                        NavigationLink(value: Ruta.ConfirmarContraseña) {
                            Text("Continuar")
                                .font(.headline)
                                .foregroundStyle(.white)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.secundary)
                                .clipShape(RoundedRectangle(cornerRadius: 12))
                        }
                        .padding(.top, 10)
                    }
                    .padding(.top, 40)
                    .padding(.horizontal, 24)
                    .padding(.bottom, 40)
                }
                .scrollDismissesKeyboard(.interactively)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(
                    Color.white
                        .clipShape(
                            UnevenRoundedRectangle(
                                topLeadingRadius: 30,
                                topTrailingRadius: 30
                            )
                        )
                )
                .ignoresSafeArea(edges: .bottom)
            }
        }
    }
}

#Preview {
    RegisterView(form: FormularioRegistro())
}
