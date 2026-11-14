//
//  MenuView.swift
//  AppDelivery
//
//  Created by Alumno on 31/10/26.
//

import SwiftUI

struct MenuView: View {
    @Environment(Sesion.self) private var sesion
    @State private var catalogo = Catalogo()
    @State private var busqueda = ""

    private var filtrados: [Producto] {
        if busqueda.isEmpty { return catalogo.productos }
        return catalogo.productos.filter {
            $0.nombre.localizedCaseInsensitiveContains(busqueda)
        }
    }

    var body: some View {
        NavigationStack {
            lista
                .navigationTitle("Menú")
                .searchable(text: $busqueda, prompt: "Buscar producto")
                .toolbar { botonSalir }
                .task { await recargar() }
                .refreshable { await recargar() }
                .onChange(of: catalogo.sesionVencida) { _, vencida in
                    if vencida { sesion.cerrar() }
                }
        }
    }

    private var lista: some View {
        List(filtrados) { producto in
            FilaProducto(producto: producto)
        }
        .overlay { estadoVacio }
    }

    @ViewBuilder
    private var estadoVacio: some View {
        if catalogo.productos.isEmpty {
            if catalogo.cargando {
                ProgressView()
            } else if let error = catalogo.mensajeError {
                ContentUnavailableView("No se pudo cargar",
                                       systemImage: "wifi.exclamationmark",
                                       description: Text(error))
            } else {
                ContentUnavailableView("No hay productos", systemImage: "fork.knife")
            }
        }
    }

    @ToolbarContentBuilder
    private var botonSalir: some ToolbarContent {
        ToolbarItem(placement: .topBarTrailing) {
            Button("Salir") { sesion.cerrar() }
        }
    }

    private func recargar() async {
        await catalogo.cargar(token: sesion.token ?? "")
    }
}

struct FilaProducto: View {
    let producto: Producto

    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: producto.icono)
                .font(.title)
                .frame(width: 44)
                .foregroundStyle(Color.secundary)
            VStack(alignment: .leading) {
                Text(producto.nombre).font(.headline)
                Text(producto.detalle)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            Spacer()
            Text(producto.precio, format: .currency(code: "PEN"))
                .bold()
        }
    }
}

#Preview {
    MenuView().environment(Sesion())
}
