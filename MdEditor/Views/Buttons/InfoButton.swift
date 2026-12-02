//
//  InfoButton.swift
//  MdEditor
//
//  Created by Zack Williams on 02-12-2026.
//

import SwiftUI

struct InfoButton: View {
    var message: String

    @State private var showInfo: Bool = false

    var body: some View {
        Button {
            showInfo = true
        } label: {
            Image(systemName: "info.circle")
        }
        .popover(isPresented: $showInfo) {
            Text(message).padding()
        }
        .buttonStyle(.borderless)
    }
}
