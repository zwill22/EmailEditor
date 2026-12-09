//
//  ZoomView.swift
//  MdEditor
//
//  Created by Zack Williams on 07-12-2026.
//

import SwiftUI

struct ZoomLayout: Layout {
    var zoom: CGFloat

    func sizeThatFits(
        proposal: ProposedViewSize,
        subviews: Subviews,
        cache: inout ()
    ) -> CGSize {
        guard let content = subviews.first else { return .zero }

        let size = content.sizeThatFits(
            ProposedViewSize(
                width: proposal.width.map { $0 / zoom },
                height: nil
            )
        )

        return CGSize(
            width: proposal.width ?? size.width * zoom,
            height: size.height * zoom
        )
    }

    func placeSubviews(
        in bounds: CGRect,
        proposal: ProposedViewSize,
        subviews: Subviews,
        cache: inout ()
    ) {
        subviews.first?.place(
            at: bounds.origin,
            anchor: .topLeading,
            proposal: ProposedViewSize(
                width: bounds.width / zoom,
                height: nil
            )
        )
    }
}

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
