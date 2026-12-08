//
//  StyleDetailView.swift
//  MdEditor
//
//  Created by Zack Williams on 03-12-2026.
//

import SwiftData
import SwiftUI

struct StyleDetailView: View {
    @Binding var style: Style

    @Environment(\.dismiss) private var dismiss
    @Environment(DataContainer.self) private var dataContainer

    @State private var editMode = false
    @State private var showDeleteConfirmation = false

    var confirmDeleteButton: some View {
        Button("Delete Style", role: .destructive) {
            dataContainer.context.delete(style)

            try? dataContainer.context.save()
            dismiss()
        }
    }

    private var deleteButton: some View {
        Button {
            showDeleteConfirmation = true
        } label: {
            Label("Delete", systemImage: "trash")
        }
        .confirmationDialog(
            "Delete Style",
            isPresented: $showDeleteConfirmation
        ) {
            confirmDeleteButton
        } message: {
            Text("The Style will be permenently deleted")
        }
    }

    var editButton: some View {
        Button {
            editMode = true
        } label: {
            Label("Edit", systemImage: "pencil")
        }
    }

    @ViewBuilder
    var toolbar: some View {
        if style.permenant {
            HStack {
                Spacer()
                Text("Style cannot be edited").foregroundStyle(.secondary)
                    .italic()
                Spacer()
            }
        } else {
            HStack {
                deleteButton
                Spacer()
                editButton
            }
        }
    }

    private func scrollText(_ text: String) -> some View {
        ScrollView(.horizontal) {
            Text(text).foregroundStyle(.secondary)
                .lineLimit(1)
                .padding(.bottom)
        }
    }

    @ViewBuilder
    private var details: some View {
        scrollText("<code style=\"\(style.code)\">")

        scrollText("<pre style=\"\(style.pre)\">")

        scrollText("<blockquote style=\"\(style.blockquote)\">")
    }

    var body: some View {
        NavigationStack {
            VStack(alignment: .leading) {
                TemplatePreview(
                    template: .constant(.plainTemplate),
                    style: $style
                )

                Spacer()

                details

                Spacer()  // Separator

                toolbar
            }
            .sheet(isPresented: $editMode) {
                EditStylesView(style: $style)
            }
            .frame(maxWidth: 496)
        }
    }
}

#Preview {
    TemplateDetailView(template: .constant(.plainTemplate))
        .sampleDataContainer()
}
