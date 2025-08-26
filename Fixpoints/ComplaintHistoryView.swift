//
//  ComplaintHistoryView.swift
//  Fixpoints
//
//  Created by Jeevaanandh Ilayaraja on 27/08/25.
//

import SwiftUI

struct ComplaintHistoryView: View {
    @EnvironmentObject var complaintVM: ComplaintViewModel
    @EnvironmentObject var themeManager: ThemeManager
    
    var body: some View {
        ScrollView {
            VStack {
                // Header with improved design
                VStack(spacing: 10) {
                    Text("Complaint History")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(themeManager.isDarkMode ? .white : .blue)
                    
                    Divider()
                        .padding(.horizontal, 40)
                        .padding(.bottom, 10)
                }
                .padding(.top, 30)
                
                if complaintVM.complaints.isEmpty {
                    VStack(spacing: 20) {
                        Image(systemName: "doc.text.magnifyingglass")
                            .font(.system(size: 60))
                            .foregroundColor(.secondary)
                            .padding(.top, 100)
                        Text("No Complaints Yet")
                            .font(.title2)
                        Text("Your submitted complaints will appear here")
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                    }
                } else {
                    LazyVStack(spacing: 20) {
                        ForEach(complaintVM.complaints) { complaint in
                            ComplaintCard(complaint: complaint)
                        }
                    }
                    .padding(20)
                }
            }
        }
    }
}

struct ComplaintCard: View {
    let complaint: Complaint
    @EnvironmentObject var themeManager: ThemeManager
    
    var statusColor: Color {
        switch complaint.status {
        case .pending: return .orange
        case .inProgress: return .blue
        case .resolved: return .green
        }
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 15) {
            HStack {
                Text(complaint.category)
                    .font(.subheadline)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(statusColor.opacity(0.2))
                    .foregroundColor(statusColor)
                    .cornerRadius(20)
                
                Spacer()
                
                Text(complaint.date, style: .date)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            Text(complaint.subcategory)
                .font(.headline)
                .fontWeight(.semibold)
            
            if !complaint.description.isEmpty {
                Text(complaint.description)
                    .font(.body)
                    .foregroundColor(.secondary)
                    .lineLimit(2)
            }
            
            HStack(spacing: 15) {
                HStack {
                    Image(systemName: complaint.hostelType.icon)
                        .foregroundColor(complaint.hostelType.color)
                    Text("\(complaint.block)-\(complaint.roomNumber)")
                        .font(.subheadline)
                }
                
                Spacer()
                
                Text(complaint.status.rawValue)
                    .font(.subheadline)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(statusColor.opacity(0.2))
                    .foregroundColor(statusColor)
                    .cornerRadius(20)
            }
        }
        .padding()
        .background(themeManager.isDarkMode ? Color.gray.opacity(0.2) : Color.white)
        .cornerRadius(20)
        .shadow(color: Color.black.opacity(0.1), radius: 5, x: 0, y: 2)
    }
}


struct ComplaintHistoryView_Previews: PreviewProvider {
    static var previews: some View {
        Group {
            ComplaintHistoryView()
                .environmentObject(ComplaintViewModel())
                .environmentObject(ThemeManager())
                .previewDisplayName("Light Mode")
            
            ComplaintHistoryView()
                .environmentObject(ComplaintViewModel())
                .environmentObject({
                    let theme = ThemeManager()
                    theme.isDarkMode = true
                    return theme
                }())
                .previewDisplayName("Dark Mode")
        }
    }
}
