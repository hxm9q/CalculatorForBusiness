import SwiftUI

struct TransactionRow: View {
    
    let transaction: Transaction
    
    @AppStorage("selected_currency") private var currencyCode: String = "EUR"
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: transaction.type.systemImage)
                .font(.title2)
                .foregroundStyle(transaction.type.color)
                .frame(width: 44)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(transaction.category)
                    .font(.headline)
                
                if let note = transaction.note, !note.isEmpty {
                    Text(note)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                
                Text(transaction.date, style: .date)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            
            Spacer()
            
            Text(transaction.signedAmount, format: .currency(code: currencyCode))
                .font(.title3)
                .fontWeight(.semibold)
                .foregroundStyle(transaction.type.color)
        }
        .padding(.vertical, 6)
    }
    
}
