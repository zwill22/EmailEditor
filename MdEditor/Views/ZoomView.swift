//
//  ZoomView.swift
//  MdEditor
//
//  Created by Zack Williams on 07-12-2026.
//

import SwiftUI

struct ZoomView<Content>: View where Content: View {
    @AppStorage("zoom") private var zoom: Int = 120

    var scaleFactor: CGFloat {
        CGFloat(zoom) / 100
    }

    var content: Content

    var body: some View {
        ZoomLayout(zoom: scaleFactor) {
            content
                .scaleEffect(scaleFactor, anchor: .topLeading)
        }
    }

    init(content: () -> Content) {
        self.content = content()
    }
}
