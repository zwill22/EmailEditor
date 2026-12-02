//
//  PreviewButton.swift
//  MdEditor
//
//  Created by Zack Williams on 02-12-2026.
//

import SwiftUI

struct PreviewButton: View {
    @Environment(\.openWindow) private var openWindow
    
    @Binding var template: Template
    
    var body: some View {
        Button("Preview", systemImage: "magnifyingglass") {
            let htmlString = template.fill(
                title: "Template: \(template.name)",
                document: .example,
                includePreview: false,
                previewText: ""
            )
            
            openWindow(id: "htmlPreview", value: htmlString)
        }
        .disabled(template.anyEmpty)
    }
}

#Preview {
    PreviewButton(template: .constant(.plainTemplate))
}
