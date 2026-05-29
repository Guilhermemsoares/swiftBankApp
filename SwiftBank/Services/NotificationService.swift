//
//  NotificationService.swift
//  SwiftBank
//
//  Created by Guilherme Moreira Soares on 25/05/26.
//

import Foundation

protocol NotificationServiceProtocol {
    func sendNotification(message: String)
}

class NotificationService: NotificationServiceProtocol {
    
    func sendNotification(message: String) {
        // Enviar notificação para o usuário
        print(message)
    }
}

