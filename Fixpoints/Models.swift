//
//  Models.swift
//  Fixpoints
//
//  Created by Jeevaanandh Ilayaraja on 27/08/25.
//

import SwiftUI

struct Complaint: Identifiable, Codable {
    var id = UUID()
    var category: String
    var subcategory: String
    var description: String
    var date = Date()
    var status: Status = .pending
    var hostelType: HostelType = .boys
    var block: String = ""
    var roomNumber: String = ""
    
    enum Status: String, Codable {
        case pending = "⏳ Pending"
        case inProgress = "🛠 In Progress"
        case resolved = "✅ Resolved"
    }
}

enum HostelType: String, Codable, CaseIterable {
    case boys = "Boys Hostel"
    case girls = "Girls Hostel"
    
    var icon: String {
        switch self {
        case .boys: return "figure.arms.open"
        case .girls: return "figure.dress"
        }
    }
    
    var color: Color {
        switch self {
        case .boys: return .blue
        case .girls: return .pink
        }
    }
    
    var blocks: [String] {
        switch self {
        case .boys: return ["A", "B", "C", "D", "E", "F", "G", "H", "I", "J", "K", "L", "M", "N", "O", "P", "Q", "R", "S", "T"]
        case .girls: return ["A", "B", "C", "D", "E", "F", "G", "H", "I", "J"]
        }
    }
}

struct ComplaintCategory: Identifiable {
    let id = UUID()
    let name: String
    let icon: String
    let subcategories: [String]
    
    static let all: [ComplaintCategory] = [
        ComplaintCategory(
            name: "Electrician",
            icon: "bolt.fill",
            subcategories: ["Tube Light", "Bulb", "Fan", "AC", "Switch", "Other"]
        ),
        ComplaintCategory(
            name: "Plumber",
            icon: "drop.fill",
            subcategories: ["Tap", "Pipe Leak", "Drain", "Shower", "Other"]
        ),
        ComplaintCategory(
            name: "Carpenter",
            icon: "hammer.fill",
            subcategories: ["Bed", "Chair", "Table", "Cupboard", "Other"]
        ),
        ComplaintCategory(
            name: "WiFi/Network",
            icon: "wifi",
            subcategories: ["Slow Speed", "No Connection", "Router Issue", "Other"]
        ),
        ComplaintCategory(
            name: "Cleaning",
            icon: "bubbles.and.sparkles.fill",
            subcategories: ["Room", "Bathroom", "Common Area", "Other"]
        ),
        ComplaintCategory(
            name: "Security",
            icon: "lock.shield.fill",
            subcategories: ["Access Issue", "Theft Report", "Safety Concern", "Other"]
        ),
        ComplaintCategory(
            name: "Other",
            icon: "questionmark.circle.fill",
            subcategories: ["Other"]
        )
    ]
}

// MARK: - ViewModels.swift
import SwiftUI
import Combine

class ComplaintViewModel: ObservableObject {
    @Published var complaints: [Complaint] = []
    @Published var selectedCategory: ComplaintCategory?
    @Published var selectedSubcategory: String = ""
    @Published var customSubcategory: String = ""
    @Published var description = ""
    
    func submitComplaint(hostelType: HostelType, block: String, roomNumber: String) {
        let finalSubcategory = selectedSubcategory == "Other" ? customSubcategory : selectedSubcategory
        
        let newComplaint = Complaint(
            category: selectedCategory?.name ?? "Unknown",
            subcategory: finalSubcategory,
            description: description,
            hostelType: hostelType,
            block: block,
            roomNumber: roomNumber
        )
        
        complaints.insert(newComplaint, at: 0)
        
        // Reset form
        selectedCategory = nil
        selectedSubcategory = ""
        customSubcategory = ""
        description = ""
    }
}

class ThemeManager: ObservableObject {
    @Published var isDarkMode = false
    @AppStorage("isDarkMode") private var storedMode = false
    
    init() {
        self.isDarkMode = storedMode
    }
    
    func toggleTheme() {
        isDarkMode.toggle()
        storedMode = isDarkMode
    }
}

class UserSettings: ObservableObject {
    @Published var hostelType: HostelType = .boys
    @Published var block: String = ""
    @Published var roomNumber: String = ""
    @Published var isOnboardingCompleted = false
}
