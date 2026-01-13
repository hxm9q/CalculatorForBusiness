import SwiftUI

struct AddTransactionView: View {
    
    @Environment(\.dismiss) private var dismiss
    @State private var form = TransactionFormData()
    
    let initialType: TransactionType?
    let onSave: (Transaction) -> Void
    
    init(initialType: TransactionType? = nil, onSave: @escaping (Transaction) -> Void) {
        self.initialType = initialType
        self.onSave = onSave
    }
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Тип операции") {
                    Picker("Тип", selection: $form.type) {
                        ForEach(TransactionType.allCases) { type in
                            Label(type.rawValue, systemImage: type.systemImage)
                                .tag(type)
                        }
                    }
                    .pickerStyle(.segmented)
                    .onChange(of: form.type) { newType in
                        if let currentCat = Category.defaults.first(where: { $0.id == form.category }),
                           currentCat.type != newType {
                            if let firstSuitable = Category.defaults.first(where: { $0.type == newType }) {
                                form.category = firstSuitable.id
                            }
                        }
                    }
                }
                
                Section("Сумма") {
                    TextField("0.00", text: $form.amount)
                        .keyboardType(.decimalPad)
                        .font(.title2)
                }
                
                Section("Категория") {
                    Picker("Категория", selection: $form.category) {
                        ForEach(Category.defaults.filter { $0.type == form.type }) { cat in
                            Text(cat.name).tag(cat.id)
                        }
                    }
                }
                
                Section("Дата") {
                    DatePicker("Дата", selection: $form.date, displayedComponents: .date)
                }
                
                Section("Заметка") {
                    TextField("Описание (необязательно)", text: $form.note)
                }
            }
            .navigationTitle("Новая операция")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Отмена") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Сохранить") {
                        if let transaction = form.toTransaction() {
                            onSave(transaction)
                            dismiss()
                        }
                    }
                    .disabled(!form.isValid)
                }
            }
            .onAppear {
                if let initialType = initialType {
                    form.type = initialType
                }
                
                if form.category.isEmpty ||
                    Category.defaults.first(where: { $0.id == form.category })?.type != form.type {
                    if let first = Category.defaults.first(where: { $0.type == form.type }) {
                        form.category = first.id
                    }
                }
            }
        }
    }
    
}
