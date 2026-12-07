//
//  ViewMenu.swift
//  MdEditor
//
//  Created by Zack Williams on 07-12-2026.
//

import SwiftUI

struct ViewMenu: View {
    @AppStorage("zoom") var zoom: Int = 120
    @AppStorage("zoomIncrement") var zoomIncrement: Int = 10
    @AppStorage("minZoom") var minZoom: Int = 10
    @AppStorage("maxZoom") var maxZoom: Int = 200
    @AppStorage("defaultZoom") var defaultZoom: Int = 120

    var body: some View {
        Button("Zoom in", systemImage: "plus.magnifyingglass") {
            zoom = min(zoom + zoomIncrement, maxZoom)
        }.keyboardShortcut("+")

        Button("Zoom out", systemImage: "minus.magnifyingglass") {
            zoom = max(zoom - zoomIncrement, minZoom)
        }.keyboardShortcut("-")

        Button("Default zoom", systemImage: "text.magnifyingglass") {
            zoom = defaultZoom
        }
    }
}
