//
//  PedidosView.swift
//  AppDelivery
//
//  Created by Alumno on 12/12/26.
//

import SwiftUI
import SwiftData

struct PedidosView: View {
    @Environment(\.dismiss) private var dismiss
    @Query private var pedidos: [Pedido]

    // Solo los pedidos del usuario con sesión activa, del más reciente al más antiguo
    init(email: String) {
        _pedidos = Query(filter: #Predicate<Pedido> { $0.usuarioEmail == email },
                         sort: \.fecha, order: .reverse)
    }

    var body: some View {
        NavigationStack {
            List(pedidos) { pedido in
                FilaPedido(pedido: pedido)
            }
            .overlay {
                if pedidos.isEmpty {
                    ContentUnavailableView("Aún no tienes pedidos",
                                           systemImage: "bag",
                                           description: Text("Tus pedidos confirmados aparecerán aquí"))
                }
            }
            .navigationTitle("Mis pedidos")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cerrar") { dismiss() }
                }
            }
        }
    }
}

struct FilaPedido: View {
    let pedido: Pedido

    var body: some View {
        DisclosureGroup {
            ForEach(pedido.items) { item in
                HStack {
                    Text("\(item.cantidad) × \(item.nombre)")
                    Spacer()
                    Text(item.precio * Double(item.cantidad), format: .currency(code: "PEN"))
                        .foregroundStyle(.secondary)
                }
                .font(.subheadline)
            }
        } label: {
            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text(pedido.fecha, format: .dateTime.day().month().year().hour().minute())
                        .font(.headline)
                    Spacer()
                    Text(pedido.total, format: .currency(code: "PEN"))
                        .bold()
                }
                Text(pedido.estado)
                    .font(.caption)
                    .foregroundStyle(Color.secundary)
            }
        }
    }
}

#Preview {
    PedidosView(email: "demo@correo.com")
        .modelContainer(for: [Pedido.self], inMemory: true)
}
