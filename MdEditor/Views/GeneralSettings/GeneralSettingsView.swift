//
//  GeneralSettingsView.swift
//  MdEditor
//
//  Created by Zack Williams on 13-11-2026.
//

import SwiftUI

struct GeneralSettingsView: View {
    @AppStorage("blockQuoteTheme")
    private var blockQuoteTheme: BlockQuoteTheme = .github

    @AppStorage("codeTheme")
    private var codeTheme: CodeTheme = .xcode

    @AppStorage("selectedColourScheme")
    private var selectedColourScheme: AppColourScheme = .system

    @State private var previewText = ""

    var body: some View {
        HSplitView {
            Form {
                Section(header: Text("App settings").font(.title2)) {
                    Picker("Colour Scheme", selection: $selectedColourScheme) {
                        ForEach(AppColourScheme.allCases) { scheme in
                            Text(scheme.rawValue.capitalized)
                        }
                    }
                    .pickerStyle(.segmented)
                }

                Spacer()

                Section(header: Text("Markdown theme").font(.title2)) {
                    Picker("Code blocks", selection: $codeTheme) {
                        ForEach(CodeTheme.allCases) { theme in
                            Text(theme.rawValue.capitalized)
                        }
                    }

                    Picker("Block Quotes", selection: $blockQuoteTheme) {
                        ForEach(BlockQuoteTheme.allCases) { theme in
                            Text(theme.rawValue.capitalized)
                        }
                    }.pickerStyle(.segmented)

                    Spacer()
                }

            }.padding()

            DocumentContentView(content: $previewText, path: .constant(nil))
                .onAppear {
                    previewText = MarkdownDocument.example.content
                }
        }
    }
}

#Preview {
    GeneralSettingsView()
}
