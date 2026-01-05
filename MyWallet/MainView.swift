//
//  ContentView.swift
//  MyWallet
//
//  Created by Arthur Guimarães on 05/01/26.
//

import SwiftUI
import SwiftData

struct MainView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \Entry.date, order: .reverse) private var entries: [Entry]

    var body: some View {
        NavigationSplitView {
            List {
                ForEach(entries) { entry in
                    createEntryRowView(for: entry)
                }
                .onDelete(perform: deleteItems)
            }
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    EditButton()
                }
                ToolbarItem {
                    NavigationLink {
                        AddEntryView()
                    } label: {
                        Label("Add Entry", systemImage: "plus")
                    }
                }
            }
            .navigationTitle("2026")
            .toolbarTitleDisplayMode(.inlineLarge)
        } detail: {
            Text("Select an entry")
        }
    }
    
    private func createEntryRowView(for entry: Entry) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Image(systemName: entry.isCredit ? "creditcard" : "banknote")
                Text(entry.name)
                Spacer()
                Text("R$ \(entry.amount, specifier: "%.2f")")
            }
            Text(entry.date, format: Date.FormatStyle(date: .numeric, time: .shortened))
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
    }

    private func deleteItems(offsets: IndexSet) {
        withAnimation {
            for index in offsets {
                modelContext.delete(entries[index])
            }
        }
    }
}

#Preview {
    MainView()
        .modelContainer(for: Entry.self, inMemory: true)
}
