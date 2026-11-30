//
//  TemplateDetailView.swift
//  MdEditor
//
//  Created by Zack Williams on 25-11-2026.
//

import SwiftData
import SwiftUI

struct TemplateDetailView: View {
    @Binding var template: Template

    @Environment(\.dismiss) private var dismiss
    @Environment(DataContainer.self) private var dataContainer

    @State private var editMode = false
    @State private var showDeleteConfirmation = false

    var confirmDeleteButton: some View {
        Button("Delete account", role: .destructive) {
            dataContainer.context.delete(template)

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
            "Delete template",
            isPresented: $showDeleteConfirmation
        ) {
            confirmDeleteButton
        } message: {
            Text("The template will be permenently deleted")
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
        if template.permenant {
            HStack {
                Spacer()
                Text("Template cannot be edited").foregroundStyle(.secondary)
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

    var body: some View {
        NavigationStack {
            VStack(alignment: .leading) {
                Label(template.name, systemImage: "envelope").font(
                    .title
                )

                Spacer()

                HTMLView(
                    html: template.fill(
                        title: "Title",
                        document: .example,
                        includePreview: false,
                        previewText: ""
                    )
                ).border(.secondary)

                Spacer()  // Separator

                toolbar
            }
            .sheet(isPresented: $editMode) {
                EditTemplateView(template: $template)
            }
            .frame(maxWidth: 496)
        }
    }
}

#Preview {
    AccountDetailView(account: .constant(EmailAccount.sample))
}
