import SwiftUI

struct QuickAddButtons: View {
    
    let onAdd: (TransactionType) -> Void
    
    var body: some View {
        HStack(spacing: 16) {
            Button {
                onAdd(.income)
            } label: {
                Label("Доход", systemImage: "arrow.up.circle.fill")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .tint(.green)
            
            Button {
                onAdd(.expense)
            } label: {
                Label("Расход", systemImage: "arrow.down.circle.fill")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .tint(.red)
        }
    }
    
}
