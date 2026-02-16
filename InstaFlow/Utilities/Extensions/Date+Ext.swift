//
//  Date+Ext.swift
//  InstaFlow
//
//  Created by LM10 on 11/02/26.
//

import Foundation

extension Date {

    func timeAgo() -> String {
        let seconds = Int(Date().timeIntervalSince(self))

        let minute = 60
        let hour = 3600
        let day = 86400
        let week = 604800

        switch seconds {
        case 0..<minute:
            return "now"
        case minute..<hour:
            return "\(seconds / minute)m"
        case hour..<day:
            return "\(seconds / hour)h"
        case day..<week:
            return "\(seconds / day)d"
        default:
            let formatter = DateFormatter()
            formatter.dateStyle = .medium
            return formatter.string(from: self)
        }
    }
}
