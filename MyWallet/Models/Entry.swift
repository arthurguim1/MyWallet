//
//  Entry.swift
//  MyWallet
//
//  Created by Arthur Guimarães on 05/01/26.
//

import Foundation
import SwiftData

@Model
class Entry: Identifiable {
    var id: UUID
    var date: Date
    var name: String
    var amount: Double
    var isCredit: Bool
    var bank: String
//    var category: Category
//    var subcategory: Subcategory
    
    init(id: UUID = UUID(), date: Date, name: String, amount: Double, isCredit: Bool, bank: String/*, category: Category*/) {
        self.id = id
        self.date = date
        self.name = name
        self.amount = amount
        self.isCredit = isCredit
        self.bank = bank
//        self.category = category
    }
}

enum EntryType {
    case pix
    case creditCard
    case transaction
    case otherCard
}

struct Category: Identifiable {
    let id: UUID
    let name: String
}

struct Subcategory: Identifiable {
    let id: UUID
    let name: String
}
