//
//  ZoomView.swift
//  MdEditor
//
//  Created by Zack Williams on 07-12-2026.
//

import SwiftUI

struct ZoomView<Content>: View where Content: View {
    @AppStorage("scale") private var scale: Double = 1.0

    var content: Content

    var body: some View {
        ZoomLayout(zoom: scale) {
            content
                .scaleEffect(scale, anchor: .topLeading)
        }
    }
    
    init(content: () -> Content) {
        self.content = content()
    }
}
