//
//  HTMLPreview.swift
//  MdEditor
//
//  Created by Zack Williams on 03-12-2026.
//

import SwiftUI

struct HTMLPreview: View {
    var html: String

    var body: some View {
        NavigationStack {
            HTMLView(html: html)
                .navigationTitle("Preview")
        }
    }
}

#Preview {
    HTMLPreview(html: DataLoader.loadSampleEmail())
}
