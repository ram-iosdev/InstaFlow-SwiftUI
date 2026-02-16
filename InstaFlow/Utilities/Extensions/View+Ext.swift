//
//  View+Ext.swift
//  InstaFlow
//
//  Created by LM10 on 11/02/26.
//

import SwiftUI

extension View {

    // Hide keyboard
    func hideKeyboard() {
        UIApplication.shared.sendAction(
            #selector(UIResponder.resignFirstResponder),
            to: nil,
            from: nil,
            for: nil
        )
    }

    // Instagram-style card shadow
    func igCardStyle() -> some View {
        self
            .background(Color.igSecondaryBackground)
            .cornerRadius(12)
            .shadow(color: .black.opacity(0.05), radius: 4, x: 0, y: 2)
    }

    // Conditional modifier
    @ViewBuilder
    func `if`<Content: View>(
        _ condition: Bool,
        transform: (Self) -> Content
    ) -> some View {
        if condition {
            transform(self)
        } else {
            self
        }
    }
}
