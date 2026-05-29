//
//  BankAccount.swift
//  SwiftBank
//
//  Created by Giovanna Moeller on 15/03/24.
//

import Foundation

protocol BankingServiceDelegate: AnyObject {
    func didPerformOperation()
}

protocol InterestingRate {
    func calculateInterestRate()
}

protocol LoanableAccount {
    func requestLoan(amount: Double)
    
}

class BankAccount {
    
    var balance: Double = 0.0
    var accountNumber: String
    var isFronze: Bool = false
    
    var notificationService: NotificationServiceProtocol
    var transactionHistoryService: TransactionHistoryServiceProtocol
   
    init(
        accountNumber: String,
        notificationService: NotificationServiceProtocol = NotificationService(),
        transactionHistoryService: TransactionHistoryServiceProtocol = TransactionHistoryService()
    ) {
        self.accountNumber = accountNumber
        self.notificationService = notificationService
        self.transactionHistoryService = transactionHistoryService
    }
    
    func performOperation(operation: BankOperation, amount: Double) -> Bool {
        
        guard !isFronze else {
            notificationService.sendNotification(message: "Account is frozen cannot operate")
            return false
        }
        
        return operation.execute(in: self, amount: amount)
    }
}
