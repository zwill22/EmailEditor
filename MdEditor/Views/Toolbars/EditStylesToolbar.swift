//
//  EditStylesToolbar.swift
//  MdEditor
//
//  Created by Zack Williams on 03-12-2026.
//

import SwiftData
import SwiftUI

struct EditStylesToolbar: ToolbarContent {
    @Binding var style: Style
    @Binding var editedStyle: Style

    @Binding var errorHandler: ErrorHandler

    @Environment(\.dismiss) private var dismiss
    @Environment(DataContainer.self) private var dataContainer

    private var unique: Bool {
        editedStyle.isUnique(in: dataContainer.context)
    }

    private func update() throws {
        style.update(other: editedStyle)

        dataContainer.context.insert(style)

        try dataContainer.context.save()
        
        dismissFn()
    }

    private func unchanged() -> Bool {
        return style.name == editedStyle.name && style.code == editedStyle.code
            && style.pre == editedStyle.pre
            && style.blockquote == editedStyle.blockquote
    }

    private func dismissFn() {
        dismiss()
    }

    private func disableSave() -> Bool {
        return !unique || unchanged()
    }

    var body: some ToolbarContent {
        EditingToolbar(
            dismiss: dismissFn,
            unchanged: unchanged,
            update: update,
            disableSaveButton: disableSave,
            errorHandler: $errorHandler,
        )
    }
}
