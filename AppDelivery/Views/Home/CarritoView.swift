//
//  CarritoView.swift
//  AppDelivery
//
//  Created by Alumno on 12/12/26.
//


import SwiftUI
import SwiftData

struct CarritoView: View {
    @Environment(Carrito.self) private var carrito
    @Environment(Sesion.self) private var sesion
    @Environment(\.modelContext) private var contexto
    @Environment(\.dismiss) private var dismiss

    @State private var pedidoRealizado = false
    @State private var errorGuardado: String?

    var body: some View {
        NavigationStack {
            Group {
                if carrito.items.isEmpty {
                    ContentUnavailableView("Tu carrito está vacío",
                                           systemImage: "cart",
                                           description: Text("Agrega productos desde el menú"))
                } else {
                    contenido
                }
            }
            .navigationTitle("Carrito")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cerrar") { dismiss() }
                }
                if !carrito.items.isEmpty {
                    ToolbarItem(placement: .primaryAction) {
                        Button("Vaciar", role: .destructive) { carrito.vaciar() }
                    }
                }
            }
            .alert("¡Pedido confirmado!", isPresented: $pedidoRealizado) {
                Button("OK") { dismiss() }
            } message: {
                Text("Tu pedido está en preparación. Puedes verlo en tu historial.")
            }
            .alert("No se pudo guardar el pedido", isPresented: mostrarError) {
                Button("OK", role: .cancel) {}
            } message: {
                Text(errorGuardado ?? "")
            }
        }
    }

    private var contenido: some View {
        VStack(spacing: 0) {
            List {
                ForEach(carrito.items) { item in
                    FilaCarrito(item: item)
                }
                .onDelete { carrito.quitar(at: $0) }
            }

            resumen
        }
    }

    private var resumen: some View {
        VStack(spacing: 14) {
            HStack {
                Text("Total").font(.title3)
                Spacer()
                Text(carrito.total, format: .currency(code: "PEN"))
                    .font(.title3.bold())
            }

            Button(action: confirmar) {
                Text("Confirmar pedido")
                    .font(.headline)
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.secundary)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            }
        }
        .padding()
        .background(.bar)
    }

    private func confirmar() {
        guard !carrito.items.isEmpty else { return }

        let pedido = Pedido(usuarioEmail: sesion.email, total: carrito.total)
        pedido.items = carrito.items.map {
            ItemPedido(nombre: $0.nombre, precio: $0.precio, cantidad: $0.cantidad)
        }
        contexto.insert(pedido)

        do {
            try contexto.save()
            carrito.vaciar()
            pedidoRealizado = true
        } catch {
            errorGuardado = error.localizedDescription
        }
    }

    private var mostrarError: Binding<Bool> {
        Binding(
            get: { errorGuardado != nil },
            set: { if !$0 { errorGuardado = nil } }
        )
    }
}

struct FilaCarrito: View {
    @Environment(Carrito.self) private var carrito
    let item: ItemCarrito

    var body: some View {
        HStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 4) {
                Text(item.nombre).font(.headline)
                Text(item.precio, format: .currency(code: "PEN"))
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            HStack(spacing: 12) {
                Button { carrito.cambiarCantidad(item, por: -1) } label: {
                    Image(systemName: "minus.circle.fill")
                }
                Text("\(item.cantidad)")
                    .font(.headline)
                    .frame(minWidth: 24)
                Button { carrito.cambiarCantidad(item, por: 1) } label: {
                    Image(systemName: "plus.circle.fill")
                }
            }
            .buttonStyle(.plain)
            .font(.title3)
            .foregroundStyle(Color.secundary)

            Text(item.precio * Double(item.cantidad), format: .currency(code: "PEN"))
                .bold()
                .frame(minWidth: 70, alignment: .trailing)
        }
    }
}

#Preview {
    let carrito = Carrito()
    carrito.agregar(Producto(id: "1", nombre: "Hamburguesa clásica", detalle: "",
                             precio: 12.5, categoria: "", icono: "fork.knife"), cantidad: 2)
    return CarritoView()
        .environment(carrito)
        .environment(Sesion())
        .modelContainer(for: [Pedido.self], inMemory: true)
}
