import SwiftUI
import Charts

struct CategoryPieChart: View {
    
    let expenses: [CategoryExpense]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Расходы по категориям")
                .font(.headline)
            
            Chart(expenses) { expense in
                SectorMark(
                    angle: .value("Сумма", expense.amount)
                )
                .foregroundStyle(by: .value("Категория", expense.category))
                .annotation(position: .overlay) {
                    Text(expense.category.prefix(10))
                        .font(.caption2)
                        .foregroundStyle(.white)
                }
            }
            .frame(height: 300)
            .chartLegend(.visible)
        }
    }
    
}
