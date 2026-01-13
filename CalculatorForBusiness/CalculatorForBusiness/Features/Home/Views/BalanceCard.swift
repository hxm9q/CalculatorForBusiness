import SwiftUI

struct BalanceCard: View {
    
    let balance: Double
    
    @AppStorage("selected_currency") private var currencyCode: String = "EUR"
    
    var body: some View {
        VStack(spacing: 8) {
            Text("Текущий баланс")
                .font(.subheadline)
                .foregroundStyle(.secondary)
            
            Text(balance, format: .currency(code: currencyCode))
                .font(.system(size: 42, weight: .semibold, design: .rounded))
                .foregroundStyle(balance >= 0 ? Color.green : Color.red)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .shadow(radius: 2)
    }
    
}
