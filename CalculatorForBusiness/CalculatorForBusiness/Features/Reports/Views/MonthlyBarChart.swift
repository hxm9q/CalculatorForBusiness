import SwiftUI
import Charts

struct MonthlyBarChart: View {
    
    let balances: [MonthlyBalance]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Доходы / Расходы по месяцам")
                .font(.headline)
            
            Chart(balances) {
                BarMark(
                    x: .value("Месяц", $0.month),
                    y: .value("Доходы", $0.income)
                )
                .foregroundStyle(.green)
                
                BarMark(
                    x: .value("Месяц", $0.month),
                    y: .value("Расходы", $0.expense)
                )
                .foregroundStyle(.red)
            }
            .frame(height: 300)
            .chartYAxis {
                AxisMarks(position: .leading)
            }
        }
    }
    
}
