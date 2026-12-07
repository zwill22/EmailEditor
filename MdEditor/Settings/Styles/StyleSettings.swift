//
//  StyleSettingsView.swift
//  MdEditor
//
//  Created by Zack Williams on 03-12-2026.
//

import SwiftData
import SwiftUI

struct StyleSettings: View {
    @State private var selection: Style? = nil
    @State private var showNewStyleView: Bool = false

    var addButton: some View {
        Button {
            showNewStyleView = true
        } label: {
            Label("Add", systemImage: "plus.circle")
        }
    }

    @ViewBuilder
    var detailView: some View {
        if let style = Binding($selection) {
            StyleDetailView(style: style)
        } else {
            ContentUnavailableView(
                "No Style selected",
                systemImage: "paintbrush.pointed"
            )
        }
    }

    var splitView: some View {
        HSplitView {
            VStack {
                StyleList(
                    selection: $selection,
                )
                .frame(width: 240)

                addButton.padding()
            }

            detailView
                .frame(
                    minWidth: 420,
                    maxWidth: .infinity,
                    maxHeight: .infinity
                )
                .padding(.horizontal)
        }
    }

    var body: some View {
        NavigationStack {
            splitView
                .navigationTitle("Style settings")
        }
        .sheet(isPresented: $showNewStyleView) {
            NewStyleView()
                .padding()
        }

    }
}

#Preview {
    StyleSettings()
        .sampleDataContainer()
}
