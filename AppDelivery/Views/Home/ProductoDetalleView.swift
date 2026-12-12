//
//  ProductoDetalleView.swift
//  AppDelivery
//
//  Created by Alumno on 28/11/26.
//


import SwiftUI

struct ProductoDetalleView: View {
    let producto: Producto
    @Environment(Carrito.self) private var carrito
    @Environment(\.dismiss) private var dismiss
    @State private var cantidad = 1

    private var subtotal: Double { producto.precio * Double(cantidad) }

    var body: some View {
        ZStack {
            Color.secundary2.ignoresSafeArea()

            VStack(spacing: 20) {
                imagen

                HStack {
                    Text(producto.precio, format: .currency(code: "PEN"))
                        .font(.title.bold())
                        .foregroundStyle(Color.secundary)
                    Spacer()
                    SelectorCantidad(cantidad: $cantidad)
                }
                .padding(.vertical, 8)
                .overlay(alignment: .top) { Divider() }
                .overlay(alignment: .bottom) { Divider() }

                VStack(alignment: .leading, spacing: 6) {
                    Text("Descripción")
                        .font(.headline)
                        .foregroundStyle(.black)
                    Text(producto.detalle.isEmpty ? "Sin descripción" : producto.detalle)
                        .font(.subheadline)
                        .foregroundStyle(.gray)
                }
                .frame(maxWidth: .infinity, alignment: .leading)

                Spacer()

                botonAgregar
            }
            .padding(24)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(
                Color.white
                    .clipShape(UnevenRoundedRectangle(topLeadingRadius: 30, topTrailingRadius: 30))
                    .ignoresSafeArea(edges: .bottom)
            )
        }
        .navigationTitle(producto.nombre)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar(.visible, for: .navigationBar)
        .toolbarBackground(Color.secundary2, for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
        .toolbarColorScheme(.dark, for: .navigationBar)
        .tint(Color.secundary)
    }

    private var imagen: some View {
        FondoPlato(icono: producto.icono, tamano: 90)
            .frame(height: 220)
            .overlay(alignment: .topLeading) {
                if !producto.categoria.isEmpty {
                    Text(producto.categoria)
                        .font(.caption.bold())
                        .foregroundStyle(.white)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 4)
                        .background(Color.secundary, in: Capsule())
                        .padding(12)
                }
            }
            .clipShape(RoundedRectangle(cornerRadius: 28))
    }

    private var botonAgregar: some View {
        Button {
            carrito.agregar(producto, cantidad: cantidad)
            dismiss()
        } label: {
            HStack(spacing: 8) {
                Image(systemName: "bag")
                Text("Agregar · \(subtotal, format: .currency(code: "PEN"))")
            }
            .font(.headline)
            .foregroundStyle(.white)
            .padding(.vertical, 14)
            .padding(.horizontal, 28)
            .frame(maxWidth: .infinity)
            .background(Color.secundary, in: Capsule())
        }
        .padding(.bottom, 8)
    }
}

#Preview {
    NavigationStack {
        ProductoDetalleView(producto: Producto(id: "1", nombre: "Hamburguesa clásica",
                                               detalle: "Carne, queso, lechuga y tomate",
                                               precio: 12.5, categoria: "Hamburguesas",
                                               icono: "fork.knife"))
    }
    .environment(Carrito())
}
