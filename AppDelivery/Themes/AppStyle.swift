//
//  AppStyle.swift
//  AppDelivery
//
//  Created by Alumno on 19/09/26.
//
import SwiftUI

struct PrimaryButton: View {
    let title: String
    var color: Color = .secundary2
    let action: () -> Void
    var body: some View {
        Text(title)
            .foregroundColor(.secundary)
            .padding(.vertical, 14)
            .frame(maxWidth: .infinity)
            .background(color)
            .shadow(radius: 10)
            .cornerRadius(20)
            .clipShape(RoundedRectangle(cornerRadius: 10))
            .bold(true)
    }
    
}

struct SecondaryButton: View {
    let title: String
    var color: Color = .backgroundBotones2
    let action: () -> Void
    var body: some View {
        Text(title)
            .foregroundColor(.secundary)
            .padding(.vertical, 14)
            .frame(maxWidth: .infinity)
            .background(color)
            .shadow(radius: 10)
            .cornerRadius(20)
            .clipShape(RoundedRectangle(cornerRadius: 10))
            .bold(true)
    }
    
}

