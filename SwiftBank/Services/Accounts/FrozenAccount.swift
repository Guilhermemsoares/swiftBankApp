//
//  FrozenAccount.swift
//  SwiftBank
//
//  Created by Guilherme Moreira Soares on 29/05/26.
//

import Foundation

class FrozenAccount: BankAccount {
    init(accountNumber: String) {
        super.init(accountNumber: accountNumber)
        isFronze = true
    }
}
