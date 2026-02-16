//
//  ActivityView.swift
//  InstaFlow
//
//  Created by LM10 on 11/02/26.
//

import SwiftUI

struct ActivityView: View {
    
    @StateObject private var viewModel = ActivityViewModel()
    
    var body: some View {
        NavigationStack {
            Group {
                if viewModel.notifications.isEmpty {
                    EmptyStateView(
                        title: "No Activity",
                        message: "Likes, comments, and follows will appear here.",
                        systemImage: "heart"
                    )
                } else {
                    ScrollView {
                        LazyVStack(spacing: 0) {
                            ForEach(viewModel.notifications) {notification in
                                NotificationCell(
                                    notification: notification,
                                    onTap: {
                                        viewModel.markAsRead(notification)
                                    }
                                )
                                
                                Divider()
                            }
                        }
                    }
                }
            }
            .navigationTitle("Activity")
            .navigationBarTitleDisplayMode(.inline)
            .background(Color.igBackground)
        }
    }
}

#Preview {
    ActivityView()
        .environmentObject(AppTheme())
}
