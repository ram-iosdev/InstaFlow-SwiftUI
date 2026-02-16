//
//  String+Ext.swift
//  InstaFlow
//
//  Created by LM10 on 11/02/26.
//

import Foundation
import UIKit

extension String {

    // Username formatter
    var usernameFormatted: String {
        hasPrefix("@") ? self : "@\(self)"
    }

    // Trim spaces
    var trimmed: String {
        trimmingCharacters(in: .whitespacesAndNewlines)
    }

    // Detect URL in bio
    var isValidURL: Bool {
        guard let url = URL(string: self) else { return false }
        return UIApplication.shared.canOpenURL(url)
    }
}

extension String {
    var isValidEmail: Bool {
        let regex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}"
        return NSPredicate(format: "SELF MATCHES %@", regex).evaluate(with: self)
    }
}
