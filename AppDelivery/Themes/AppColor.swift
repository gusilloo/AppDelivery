//
//  AppColor.swift
//  AppDelivery
//
//  Created by Alumno on 19/09/26.
//
import SwiftUI
enum LogTopic {
    case info
    case warning
    case error
}


extension Color {
    static let appColorBackground = Color.backgroundPrimary
    static let appColorBackgrondSecondary = Color.secundary
    static let appColorButtons = Color.backgroundBotones
    static let appColorButtons2 = Color.backgroundBotones2
    static let appColorBackgroudSecondary2 = Color.secundary2
}

extension LogTopic {
    var color: Color {
        switch self {
        case .info:
            return .blue
        case .warning:
            return .yellow
        case .error:
            return .red
        }
    }
}
