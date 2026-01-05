//
//  Item.swift
//  MyWallet
//
//  Created by Arthur Guimarães on 05/01/26.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}
