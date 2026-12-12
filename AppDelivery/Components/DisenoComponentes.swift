//
//  DisenoComponentes.swift
//  AppDelivery
//
//  Created by Alumno on 12/12/26.
//


import SwiftUI

// MARK: - Fondo degradado que reemplaza a la foto del plato

struct FondoPlato: View {
    let icono: String
    var tamano: CGFloat = 54

    var body: some View {
        ZStack {
            LinearGradient(colors: [Color.secundary2.opacity(0.55), Color.secundary.opacity(0.35)],
                           startPoint: .topLeading, endPoint: .bottomTrailing)
            Image(systemName: icono)
                .font(.system(size: tamano))
                .foregroundStyle(Color.secundary)
        }
    }
}

// MARK: - Tarjeta del menú

struct TarjetaProducto: View {
    let producto: Producto
    let onAgregar: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            FondoPlato(icono: producto.icono)
                .frame(height: 130)
                .overlay(alignment: .bottomTrailing) {
                    Text(producto.precio, format: .currency(code: "PEN"))
                        .font(.caption.bold())
                        .foregroundStyle(.white)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 3)
                        .background(Color.secundary, in: Capsule())
                        .padding(8)
                }
                .clipShape(RoundedRectangle(cornerRadius: 22))

            HStack(alignment: .top, spacing: 6) {
                VStack(alignment: .leading, spacing: 2) {
                    Text(producto.nombre)
                        .font(.subheadline.bold())
                        .foregroundStyle(.black)
                        .lineLimit(2, reservesSpace: true)
                    Text(producto.detalle)
                        .font(.caption2)
                        .foregroundStyle(.gray)
                        .lineLimit(2, reservesSpace: true)
                }
                .frame(maxWidth: .infinity, alignment: .leading)

                Button(action: onAgregar) {
                    Image(systemName: "cart.badge.plus")
                        .font(.caption)
                        .foregroundStyle(.white)
                        .frame(width: 30, height: 30)
                        .background(Color.secundary, in: RoundedRectangle(cornerRadius: 9))
                }
                .buttonStyle(.plain)
            }
        }
    }
}

// MARK: - Barra naranja inferior

struct BarraInferior: View {
    let cantidadCarrito: Int
    let mostrarNuevo: Bool
    let alPedidos: () -> Void
    let alCarrito: () -> Void
    let alNuevo: () -> Void

    var body: some View {
        HStack {
            elemento(icono: "clock.arrow.circlepath", texto: "Pedidos", accion: alPedidos)

            elemento(icono: "cart", texto: "Carrito", accion: alCarrito)
                .overlay(alignment: .top) {
                    if cantidadCarrito > 0 {
                        Text("\(cantidadCarrito)")
                            .font(.caption2.bold())
                            .foregroundStyle(Color.secundary)
                            .padding(5)
                            .background(Color.white, in: Circle())
                            .offset(x: 16, y: -6)
                    }
                }

            if mostrarNuevo {
                elemento(icono: "plus.circle", texto: "Nuevo", accion: alNuevo)
            }
        }
        .padding(.top, 14)
        .padding(.bottom, 8)
        .frame(maxWidth: .infinity)
        .background(
            Color.secundary
                .clipShape(UnevenRoundedRectangle(topLeadingRadius: 30, topTrailingRadius: 30))
                .ignoresSafeArea(edges: .bottom)
        )
    }

    private func elemento(icono: String, texto: String, accion: @escaping () -> Void) -> some View {
        Button(action: accion) {
            VStack(spacing: 3) {
                Image(systemName: icono).font(.title2)
                Text(texto).font(.caption2)
            }
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
        }
        .buttonStyle(.plain)
    }
}
