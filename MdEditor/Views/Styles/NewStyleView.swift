//
//  NewStyleView.swift
//  MdEditor
//
//  Created by Zack Williams on 03-12-2026.
//

import SwiftData
import SwiftUI

struct NewStyleView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(DataContainer.self) private var dataContainer

    @State private var newStyle: Style = .none
    
    private var unique: Bool {
        newStyle.isUnique(in: dataContainer.context)
    }

    private var resetButton: some View {
        Button("Reset", systemImage: "arrow.counterclockwise") {
            newStyle = .none
        }
        .disabled(newStyle.allEmpty)
    }

    private var cancelButton: some View {
        Button("Cancel", systemImage: "x.circle") {
            dismiss()
        }
    }

    private var addButton: some View {
        Button("Add", systemImage: "plus.circle") {
            dataContainer.context.insert(newStyle)

            do {
                try dataContainer.context.save()
                dismiss()
            } catch {
                // Don't dismiss
            }
        }
        .disabled(!unique)
    }

    @ToolbarContentBuilder
    private var toolbarContent: some ToolbarContent {
        ToolbarItem(placement: .automatic) {
            resetButton
        }
        
        ToolbarItem(placement: .cancellationAction) {
            cancelButton
        }

        ToolbarItem(placement: .confirmationAction) {
            addButton
        }
    }

    var body: some View {
        NavigationStack {
            StyleEditor(style: $newStyle)
                .navigationTitle("Add New Style")
                .toolbar {
                    toolbarContent
                }
        }
        .padding()
    }
}

#Preview {
    NewTemplateView()
}
