//
//  ContentView.swift
//  WeSplit
//
//  Created by Harshith on 31/05/26.
//

import SwiftUI

struct ContentView: View {
    @State private var amount: Double = 0.0
    @State private var numberOfPeople: Int = 2
    @State private var tipPercentage: Int = 10
    @FocusState private var isAmountFocused: Bool
    
    let tipPercentages: [Int] = [0, 10, 20, 30, 40]
    
    var totalPerPerson: Double {
        let tipAmount = amount * Double(tipPercentage) / 100
        return (amount + tipAmount) / Double(numberOfPeople)
    }
    
    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField("Amount", value: $amount, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))
                        .keyboardType(.decimalPad)
                        .focused($isAmountFocused)
                    Picker("Number of People", selection: $numberOfPeople){
                        ForEach(2..<10){
                            Text("\($0) people").tag($0)
                        }
                    }
                }
                
                Section {
                    Picker("Tip Percentage", selection: $tipPercentage) {
                        ForEach(tipPercentages, id: \.self) {
                            Text($0, format: .percent)
                        }
                    }.pickerStyle(.segmented)
                } header: {
                    Text("How much tip you want to leave?")
                }
                
                Section {
                    Text(totalPerPerson, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))
                }
            }
            .navigationTitle("WeSplit")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItemGroup(placement: .keyboard) {
                    Button("Done") {
                        isAmountFocused.toggle()
                    }
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
