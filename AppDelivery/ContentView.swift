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
    @State private var path = NavigationPath()
    @State private var form = FormularioRegistro()

    var body: some View {
        if sesion.token != nil {
            HomeView()
        } else {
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
