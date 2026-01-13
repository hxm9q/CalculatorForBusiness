import Foundation

struct Category: Identifiable, Hashable, Codable {
    let id: String
    let name: String
    let type: TransactionType
    
    static let defaults: [Category] = [
        .init(id: "sales",    name: "Продажи",      type: .income),
        .init(id: "services", name: "Услуги",       type: .income),
        .init(id: "salary",   name: "Зарплата",     type: .expense),
        .init(id: "rent",     name: "Аренда",       type: .expense),
        .init(id: "ads",      name: "Реклама",      type: .expense),
        .init(id: "transport",name: "Транспорт",    type: .expense),
        .init(id: "other",    name: "Прочее",       type: .expense),
    ]
}
