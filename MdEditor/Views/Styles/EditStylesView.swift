//
//  EditStylesView.swift
//  MdEditor
//
//  Created by Zack Williams on 03-12-2026.
//

import SwiftUI

struct EditStylesView: View {
    @Binding var style: Style

    @State private var editedStyle: Style = .none

    @State private var errorHandler: ErrorHandler = .init()

    private var toolbarContent: some ToolbarContent {
        EditStylesToolbar(
            style: $style,
            editedStyle: $editedStyle,
            errorHandler: $errorHandler
        )
    }

    var body: some View {
        NavigationStack {
            StyleEditor(style: $editedStyle)
            .navigationTitle("Edit Style")
        }
        .onAppear {
            editedStyle.update(other: style)
        }
        .toolbar {
            toolbarContent
        }
        .padding()
    }
}

#Preview {
    EditStylesView(style: .constant(.default))
        .sampleDataContainer()
}
