import Foundation
import SwiftUI

enum TransactionType: String, Codable, CaseIterable, Identifiable {
    case income  = "Доход"
    case expense = "Расход"
    
    var id: String { rawValue }
    
    var systemImage: String {
        switch self {
        case .income:  "arrow.up.circle.fill"
        case .expense: "arrow.down.circle.fill"
        }
    }
    
    var color: Color {
        switch self {
        case .income:  .green
        case .expense: .red
        }
    }
}

struct Transaction: Identifiable, Codable {
    let id: UUID
    let type: TransactionType
    let amount: Double
    let category: String
    let date: Date
    let note: String?
    
    init(
        id: UUID = UUID(),
        type: TransactionType,
        amount: Double,
        category: String,
        date: Date = Date(),
        note: String? = nil
    ) {
        self.id = id
        self.type = type
        self.amount = amount
        self.category = category
        self.date = date
        self.note = note
    }
    
    var signedAmount: Double {
        type == .income ? amount : -amount
    }
}
