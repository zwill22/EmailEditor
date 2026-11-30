//
//  TemplateSettingsView.swift
//  MdEditor
//
//  Created by Zack Williams on 25-11-2026.
//

import SwiftData
import SwiftUI

struct TemplateSettingsView: View {
    @State private var selection: Template? = nil
    @State private var showNewTemplateView: Bool = false

    var addButton: some View {
        Button {
            showNewTemplateView = true
        } label: {
            Label("Add", systemImage: "plus.circle")
        }
    }
    
    var listView: some View {
        VStack {
            TemplateListView(
                selection: $selection,
            )

            addButton.padding()
        }
    }

    @ViewBuilder
    var detailView: some View {
        if let template = Binding($selection) {
            TemplateDetailView(template: template)
        } else {
            ContentUnavailableView(
                "No template selected",
                systemImage: "mail.stack"
            )
        }
    }

    var splitView: some View {
        HSplitView {
            listView
                .frame(minWidth: 248, maxHeight: .infinity)

            detailView
                .frame(
                    minWidth: 524,
                    maxHeight: .infinity
                )
                .padding(.horizontal)
        }
    }

    var body: some View {
        NavigationStack {
            splitView
                .navigationTitle("Template settings")
        }
        .sheet(isPresented: $showNewTemplateView) {
            NewTemplateView()
        }

    }
}

#Preview {
    TemplateSettingsView()
        .sampleDataContainer()
}
