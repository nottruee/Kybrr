//
//  NewEntryView.swift
//  Kybrr
//
//  Created by Cole on 11/22/26.
//

import SwiftData
import SwiftUI

struct NewEntryView: View {
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss

    @State private var title = ""
    @State private var text = ""
    @State private var saveFailed = false

    var body: some View {
        NavigationStack {
            TextField("Title", text: $title)
                .font(.title2)
                .padding([.horizontal, .top])
            
            Divider()
            
            TextEditor(text: $text)
                .padding(2)
                .navigationTitle("New entry")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .cancellationAction) {
                        Button { dismiss() } label: {
                            Image(systemName: "chevron.backward")
                        }
                    }
                    ToolbarItem(placement: .confirmationAction) {
                        /*Button("Save") { save() }
                            .disabled(title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty || text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)*/
                        Button { save() } label: {
                            Image(systemName: "checkmark")
                        }
                        .disabled(title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                    }
                }
                .alert("Couldn't save entry", isPresented: $saveFailed) {
                    Button("OK", role: .cancel) {}
                }
        }
    }

    private func save() {
        do {
            let newEntry = try Entry(text: text, title: title)   // ← encryption happens here
            context.insert(newEntry)
            try context.save()
            dismiss()
        } catch {
            saveFailed = true
        }
    }
}
