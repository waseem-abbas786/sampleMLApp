//
//  ContentView.swift
//  sampleMLApp
//
//  Created by Waseem Abbas on 02/09/2025.
//
import SwiftUI
import CoreML

struct ContentView: View {
    @State private var sugar: String = ""
    @State private var bp: String = ""
    @State private var age: String = ""
    @State private var message: String = ""

    var body: some View {
        VStack(spacing: 20) {
            TextField("Enter Sugar Level", text: $sugar)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .keyboardType(.decimalPad)

            TextField("Enter BP", text: $bp)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .keyboardType(.decimalPad)

            TextField("Enter Age", text: $age)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .keyboardType(.numberPad)

            Button("Predict") {
                predict()
            }
            .padding()
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(10)

            Text("Prediction: \(message)")
                .font(.headline)
                .padding()
        }
        .padding()
    }

    func predict() {
        guard let sugarVal = Double(sugar),
              let bpVal = Double(bp),
              let ageVal = Double(age) else {
            message = "⚠️ Please enter valid numbers"
            return
        }

        do {
            let model = try HealthModel(configuration: MLModelConfiguration())
            let input = HealthModelInput(Sugar: Int64(sugarVal), BP: Int64(bpVal), Age: Int64(ageVal))
            let prediction = try model.prediction(input: input)
            message = prediction.Message  // <- your target column name
        } catch {
            message = "❌ Prediction failed: \(error.localizedDescription)"
        }
    }
}


#Preview {
    ContentView()
}
