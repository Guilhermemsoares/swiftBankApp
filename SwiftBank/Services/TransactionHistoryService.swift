//
//  TransactionHistoryService.swift
//  SwiftBank
//
//  Created by Guilherme Moreira Soares on 25/05/26.
//

import Foundation

protocol TransactionHistoryServiceProtocol {
    var transaction: [String] { get set }
    func addTransaction(message: String)
}

class TransactionHistoryService: TransactionHistoryServiceProtocol {
    var transaction: [String] = []
    
    func addTransaction(message: String) {
        transaction.insert(message, at: 0)
    }
}
