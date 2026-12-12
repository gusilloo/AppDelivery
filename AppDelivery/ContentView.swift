//
//  ContentView.swift
//  AppDelivery
//
//  Created by Alumno on 12/09/26.
//

import SwiftUI

enum Ruta: Hashable {
    case LoginView
    case RegisterView
    case ConfirmarContraseña
}

struct ContentView: View {
    @Environment(Sesion.self) private var sesion
<<<<<<< HEAD
=======
    @State private var path = NavigationPath()
    @State private var form = FormularioRegistro()
>>>>>>> 4ea1f25003dc7817b601dede07f90af6bef9bbe8

    var body: some View {
        if sesion.token != nil {
            HomeView()
        } else {
<<<<<<< HEAD
            PantallaInicio()
        }
    }
}

// El estado vive aquí: al iniciar sesión esta vista desaparece,
// y al cerrar sesión se crea nueva, con el formulario y la navegación vacíos.
struct PantallaInicio: View {
    @State private var path = NavigationPath()
    @State private var form = FormularioRegistro()

    var body: some View {
        NavigationStack(path: $path) {
            ZStack {
                Color.secundary.ignoresSafeArea()

                VStack {
                    Image("Image")
                    Text("YUM QUICK")
                        .foregroundStyle(.backgroundBotones2)
                        .bold(true)
                        .font(.system(size: 30))

                    NavigationLink(value: Ruta.LoginView) {
                        PrimaryButton(title: "Iniciar sesión", action: {})
                    }
                    NavigationLink(value: Ruta.RegisterView) {
                        SecondaryButton(title: "Registrarse", action: {})
                    }
                }
                .padding()
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .navigationDestination(for: Ruta.self) { ruta in
                    switch ruta {
                    case .LoginView: LoginView()
                    case .RegisterView: RegisterView(form: form)
                    case .ConfirmarContraseña: ConfirmarContraseña(form: form)
=======
            NavigationStack(path: $path) {
                ZStack {
                    Color.secundary.ignoresSafeArea()

                    VStack {
                        Image("Image")
                        Text("YUM QUICK")
                            .foregroundStyle(.backgroundBotones2)
                            .bold(true)
                            .font(.system(size: 30))

                        NavigationLink(value: Ruta.LoginView) {
                            PrimaryButton(title: "Iniciar sesión", action: {})
                        }
                        NavigationLink(value: Ruta.RegisterView) {
                            SecondaryButton(title: "Registrarse", action: {})
                        }
                    }
                    .padding()
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .navigationDestination(for: Ruta.self) { ruta in
                        switch ruta {
                        case .LoginView: LoginView()
                        case .RegisterView: RegisterView(form: form)
                        case .ConfirmarContraseña: ConfirmarContraseña(form: form)
                        }
>>>>>>> 4ea1f25003dc7817b601dede07f90af6bef9bbe8
                    }
                }
            }
        }
    }
}

#Preview {
    ContentView()
        .environment(Sesion())
        .environment(Carrito())
}
