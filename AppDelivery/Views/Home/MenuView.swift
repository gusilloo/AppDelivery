//
//  MenuView.swift
//  AppDelivery
//
//  Created by Alumno on 31/10/26.
//


import SwiftUI
import SwiftData

struct MenuView: View {
    @Environment(Sesion.self) private var sesion
    @Environment(Carrito.self) private var carrito
    @State private var catalogo = Catalogo()

    @State private var busqueda = ""
    @State private var categoria: String?

    @State private var mostrandoNuevo = false
    @State private var mostrandoCarrito = false
    @State private var mostrandoPedidos = false
    @State private var productoEnEdicion: Producto?
    @State private var productoAEliminar: Producto?
    @State private var confirmandoEliminar = false

    private let columnas = [GridItem(.flexible(), spacing: 16),
                            GridItem(.flexible(), spacing: 16)]

    private var categorias: [String] {
        Array(Set(catalogo.productos.map(\.categoria).filter { !$0.isEmpty })).sorted()
    }

    private var filtrados: [Producto] {
        catalogo.productos.filter { p in
            (categoria == nil || p.categoria == categoria) &&
            (busqueda.isEmpty || p.nombre.localizedCaseInsensitiveContains(busqueda))
        }
    }

    var body: some View {
        NavigationStack {
            ZStack(alignment: .bottom) {
                Color.secundary2.ignoresSafeArea()

                VStack(spacing: 0) {
                    cabecera
                    panel
                }

                BarraInferior(cantidadCarrito: carrito.cantidadTotal,
                              mostrarNuevo: sesion.esAdmin,
                              alPedidos: { mostrandoPedidos = true },
                              alCarrito: { mostrandoCarrito = true },
                              alNuevo: { mostrandoNuevo = true })
            }
            .navigationDestination(for: Producto.self) { producto in
                ProductoDetalleView(producto: producto)
            }
            .toolbar(.hidden, for: .navigationBar)
        }
        .sheet(isPresented: $mostrandoNuevo) { formularioNuevo }
        .sheet(item: $productoEnEdicion) { producto in formularioEdicion(producto) }
        .sheet(isPresented: $mostrandoCarrito) { CarritoView() }
        .sheet(isPresented: $mostrandoPedidos) { PedidosView(email: sesion.email) }
        .alert("No se pudo completar", isPresented: mostrarError) {
            Button("OK", role: .cancel) {}
        } message: {
            Text(catalogo.errorAccion ?? "")
        }
        .confirmationDialog("¿Eliminar este producto?",
                            isPresented: $confirmandoEliminar,
                            titleVisibility: .visible,
                            presenting: productoAEliminar) { producto in
            Button("Eliminar", role: .destructive) {
                Task { await catalogo.eliminar(producto, sesion: sesion) }
            }
            Button("Cancelar", role: .cancel) {}
        }
        .onChange(of: catalogo.sesionVencida) { _, vencida in
            if vencida { sesion.cerrar() }
        }
    }

    // MARK: Cabecera amarilla

    private var cabecera: some View {
        HStack {
            Button {
                carrito.vaciar()
                sesion.cerrar()
            } label: {
                Image(systemName: "rectangle.portrait.and.arrow.right")
                    .font(.title3)
                    .foregroundStyle(Color.secundary)
                    .frame(width: 32, height: 32)
            }

            Spacer()

            Text("Menú")
                .font(.system(size: 30, weight: .bold))
                .foregroundStyle(.white)

            Spacer()

            Color.clear.frame(width: 32, height: 32)
        }
        .padding(.horizontal, 24)
        .padding(.top, 8)
        .padding(.bottom, 28)
    }

    // MARK: Panel blanco

    private var panel: some View {
        VStack(spacing: 14) {
            Text("¡Descubre nuestros platos!")
                .font(.headline)
                .foregroundStyle(Color.secundary)

            buscador

            if !categorias.isEmpty { filtroCategorias }

            ScrollView {
                LazyVGrid(columns: columnas, spacing: 22) {
                    ForEach(filtrados) { producto in
                        NavigationLink(value: producto) {
                            TarjetaProducto(producto: producto) {
                                carrito.agregar(producto, cantidad: 1)
                            }
                        }
                        .buttonStyle(.plain)
                        .contextMenu { opcionesAdmin(para: producto) }
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 8)
                .padding(.bottom, 120)
            }
            .overlay { estadoVacio }
            .refreshable { await catalogo.cargar(sesion: sesion) }
        }
        .padding(.top, 24)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(
            Color.white
                .clipShape(UnevenRoundedRectangle(topLeadingRadius: 30, topTrailingRadius: 30))
                .ignoresSafeArea(edges: .bottom)
        )
        .task { await catalogo.cargar(sesion: sesion) }
    }

    private var buscador: some View {
        HStack(spacing: 8) {
            Image(systemName: "magnifyingglass").foregroundStyle(.gray)
            TextField("Buscar producto", text: $busqueda)
                .foregroundStyle(.black)
                .autocorrectionDisabled()
        }
        .padding(12)
        .background(Color(.systemGray6))
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .padding(.horizontal, 20)
    }

    private var filtroCategorias: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                chip("Todos", seleccionado: categoria == nil) { categoria = nil }
                ForEach(categorias, id: \.self) { nombre in
                    chip(nombre, seleccionado: categoria == nombre) { categoria = nombre }
                }
            }
            .padding(.horizontal, 20)
        }
    }

    private func chip(_ texto: String, seleccionado: Bool, accion: @escaping () -> Void) -> some View {
        Button(action: accion) {
            Text(texto)
                .font(.subheadline)
                .foregroundStyle(seleccionado ? Color.white : Color.secundary)
                .padding(.horizontal, 14)
                .padding(.vertical, 7)
                .background(seleccionado ? Color.secundary : Color.secundary.opacity(0.12), in: Capsule())
        }
        .buttonStyle(.plain)
    }

    // Mantén presionada una tarjeta para editar o eliminar (solo el admin)
    @ViewBuilder
    private func opcionesAdmin(para producto: Producto) -> some View {
        if sesion.esAdmin && producto.editable {
            Button {
                productoEnEdicion = producto
            } label: {
                Label("Editar", systemImage: "pencil")
            }
            Button(role: .destructive) {
                productoAEliminar = producto
                confirmandoEliminar = true
            } label: {
                Label("Eliminar", systemImage: "trash")
            }
        }
    }

    @ViewBuilder
    private var estadoVacio: some View {
        if filtrados.isEmpty {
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

    // MARK: Formularios

    private var formularioNuevo: some View {
        ProductoFormView { datos in
            await catalogo.crear(datos, sesion: sesion)
        }
    }

    private func formularioEdicion(_ producto: Producto) -> some View {
        ProductoFormView(producto: producto) { datos in
            await catalogo.actualizar(producto, con: datos, sesion: sesion)
        }
    }

    private var mostrarError: Binding<Bool> {
        Binding(
            get: { catalogo.errorAccion != nil },
            set: { if !$0 { catalogo.errorAccion = nil } }
        )
    }
}

#Preview {
    MenuView()
        .environment(Sesion())
        .environment(Carrito())
        .modelContainer(for: [Pedido.self], inMemory: true)
}
