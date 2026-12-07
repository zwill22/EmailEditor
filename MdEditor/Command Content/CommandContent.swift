//
//  CommandContent.swift
//  MdEditor
//
//  Created by Zack Williams on 07-12-2026.
//

import SwiftUI

struct CommandContent: Commands {
    @AppStorage("scale") private var scale: Double = 1.2
    
    @ViewBuilder
    private var viewMenu: some View {
        Button("Zoom in", systemImage: "plus.magnifyingglass") {
            scale = scale * 1.1
        }.keyboardShortcut("+")
        
        Button("Zoom out", systemImage: "minus.magnifyingglass") {
            scale = scale / 1.1
        }.keyboardShortcut("-")
        
        
        Button("Default zoom", systemImage: "text.magnifyingglass") {
            scale = 1.2
        }
    }
    
    var body: some Commands {
        CommandGroup(before: .toolbar) {
            viewMenu
        }
    }
}

