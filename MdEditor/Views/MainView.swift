//
//  MainView.swift
//  MdEditor
//
//  Created by Zack Williams on 21-10-2026.
//

import SwiftUI

struct MainView: View {
    @State private var selection: MarkdownDocument? = nil

    @State private var showSidebar = true
    @State private var showNewDocumentView = false
    @State private var visibility: NavigationSplitViewVisibility = .all
    @State private var errorHandler: ErrorHandler = .init()

    private var toolbarContent: some ToolbarContent {
        DocumentListToolbar(
            showSidebar: $showSidebar,
            showNewDocumentView: $showNewDocumentView,
            visibility: $visibility,
            errorHandler: $errorHandler
        )
    }

    var body: some View {
        NavigationSplitView(columnVisibility: $visibility) {
            ListView(
                selection: $selection,
            )
            .toolbar(removing: visibility == .detailOnly ? .sidebarToggle : nil)
            .toolbar {
                toolbarContent
            }
        } detail: {
            if showNewDocumentView {
                NewDocumentView(showing: $showNewDocumentView).onDisappear {
                    showSidebar = true
                }

            } else if let document = Binding($selection) {
                DocumentDetailView(
                    document: document,
                    showSidebar: $showSidebar,
                )
            } else {
                ContentUnavailableView(
                    "Select document",
                    systemImage: "exclamationmark.circle.fill"
                )
            }
        }
        .onChange(of: showSidebar) { oldValue, newValue in
            if newValue == true {
                visibility = .all
            }

            if newValue == false {
                visibility = .detailOnly
            }
        }
        .alert(isPresented: $errorHandler.hasError, error: errorHandler.error) {
        }
    }
}

#Preview {
    MainView()
        .sampleDataContainer()
}
