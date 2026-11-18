//
//  DocumentListToolbar.swift
//  MdEditor
//
//  Created by Zack Williams on 18-11-2026.
//

import SwiftData
import SwiftUI

struct DocumentListToolbar: ToolbarContent {
    @Binding var showSidebar: Bool
    @Binding var showNewDocumentView: Bool
    @Binding var visibility: NavigationSplitViewVisibility
    @Binding var errorHandler: ErrorHandler

    @ToolbarContentBuilder
    private var toolbarContent: some ToolbarContent {
        ToolbarItem {
            ImportButton(errorHandler: $errorHandler)
        }

        ToolbarItem {
            Button("New document", systemImage: "document.badge.plus") {
                showNewDocumentView = true
                showSidebar = false
                visibility = .detailOnly
            }
        }
    }

    var body: some ToolbarContent {
        if showSidebar {
            toolbarContent
        }
    }
}
