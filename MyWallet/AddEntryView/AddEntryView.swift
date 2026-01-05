//
//  AddEntryView.swift
//  MyWallet
//
//  Created by Arthur Guimarães on 05/01/26.
//

import SwiftData
import SwiftUI

struct AddEntryView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    @State var entryName: String = ""
    @State var dateSelected = Date()
    @State var textAmount: String = ""
    @State var isCreditCard: Bool = false
    
    var isDoneButtonDisabled: Bool {
        entryName == "" && textAmount == ""
    }
    
    var body: some View {
        Form {
            TextField("Description", text: $entryName)
            DatePicker("Select date", selection: $dateSelected, displayedComponents: [.date])
            TextField("Amount", text: $textAmount)
                .keyboardType(.decimalPad)
            Toggle("Is credit card", isOn: $isCreditCard)
        }
        .toolbar {
            ToolbarItem {
                Button("Done", action: addEntry)
                    .buttonStyle(.glassProminent)
                    .disabled(isDoneButtonDisabled)
            }
        }
        .navigationTitle("Add new entry")
        .navigationBarTitleDisplayMode(.inline)
    }
    
    private func addEntry() {
        let numberFormatter = NumberFormatter()
        numberFormatter.numberStyle = .decimal
        let amount = numberFormatter.number(from: textAmount)?.doubleValue ?? .zero
        
        let newEntry = Entry(date: dateSelected, name: entryName, amount: amount, isCredit: isCreditCard, bank: "Test")
        modelContext.insert(newEntry)
        dismiss()
    }
}

#Preview {
    AddEntryView()
}
