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


