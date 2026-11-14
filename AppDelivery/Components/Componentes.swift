//
//  Componentes.swift
//  AppDelivery
//
//  Created by Alumno on 17/10/26.
//

import SwiftUI

struct CampoFormulario: View {
    let titulo: String
    let placeholder: String
    @Binding var texto: String
    var esSeguro = false
    var teclado: UIKeyboardType = .default

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(titulo)
                .font(.subheadline)
                .foregroundStyle(.black)
            Group {
                if esSeguro {
                    SecureField(placeholder, text: $texto)
                } else {
                    TextField(placeholder, text: $texto)
                        .keyboardType(teclado)
                        .textInputAutocapitalization(teclado == .emailAddress ? .never : .words)
                        .autocorrectionDisabled()
                }
            }
            .padding()
            .background(Color(.systemGray6))
            .clipShape(RoundedRectangle(cornerRadius: 12))
        }
    }
}

struct SelectorCantidad: View {
    @Binding var cantidad: Int

    var body: some View {
        HStack(spacing: 16) {
            Button { if cantidad > 1 { cantidad -= 1 } } label: {
                Image(systemName: "minus.circle.fill")
            }
            Text("\(cantidad)")
                .font(.headline)
                .frame(minWidth: 30)
            Button { cantidad += 1 } label: {
                Image(systemName: "plus.circle.fill")
            }
        }
        .buttonStyle(.plain)
        .font(.title2)
        .foregroundStyle(Color.secundary)
    }
}
