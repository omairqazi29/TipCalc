import SwiftUI

struct ContentView: View {
    @State private var billAmount: String = ""
    @State private var tipPercentage: Double = 15.0
    @State private var numberOfPeople: Int = 1

    private var tipAmount: Double {
        let bill = Double(billAmount) ?? 0
        return bill * (tipPercentage / 100)
    }

    private var totalAmount: Double {
        let bill = Double(billAmount) ?? 0
        return bill + tipAmount
    }

    private var amountPerPerson: Double {
        return totalAmount / Double(numberOfPeople)
    }

    var body: some View {
        NavigationView {
            ZStack {
                LinearGradient(
                    gradient: Gradient(colors: [Color(red: 0.2, green: 0.6, blue: 0.86), Color(red: 0.4, green: 0.2, blue: 0.8)]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()

                VStack(spacing: 25) {
                    Text("Tip Calculator")
                        .font(.system(size: 36, weight: .bold))
                        .foregroundColor(.white)
                        .padding(.top, 40)

                    VStack(alignment: .leading, spacing: 15) {
                        Text("Bill Amount")
                            .font(.headline)
                            .foregroundColor(.white.opacity(0.9))

                        HStack {
                            Text("$")
                                .font(.system(size: 24, weight: .semibold))
                                .foregroundColor(.white)
                            TextField("0.00", text: $billAmount)
                                .font(.system(size: 28, weight: .semibold))
                                .keyboardType(.decimalPad)
                                .foregroundColor(.white)
                        }
                        .padding()
                        .background(Color.white.opacity(0.2))
                        .cornerRadius(12)
                    }
                    .padding(.horizontal)

                    VStack(alignment: .leading, spacing: 15) {
                        HStack {
                            Text("Tip Percentage")
                                .font(.headline)
                                .foregroundColor(.white.opacity(0.9))
                            Spacer()
                            Text("\(Int(tipPercentage))%")
                                .font(.system(size: 22, weight: .bold))
                                .foregroundColor(.white)
                        }

                        Slider(value: $tipPercentage, in: 0...30, step: 1)
                            .accentColor(.white)

                        HStack {
                            ForEach([10, 15, 18, 20], id: \.self) { percentage in
                                Button(action: {
                                    tipPercentage = Double(percentage)
                                }) {
                                    Text("\(percentage)%")
                                        .font(.system(size: 16, weight: .semibold))
                                        .frame(maxWidth: .infinity)
                                        .padding(.vertical, 10)
                                        .background(tipPercentage == Double(percentage) ? Color.white : Color.white.opacity(0.3))
                                        .foregroundColor(tipPercentage == Double(percentage) ? Color(red: 0.3, green: 0.4, blue: 0.8) : .white)
                                        .cornerRadius(8)
                                }
                            }
                        }
                    }
                    .padding(.horizontal)

                    VStack(alignment: .leading, spacing: 15) {
                        HStack {
                            Text("Number of People")
                                .font(.headline)
                                .foregroundColor(.white.opacity(0.9))
                            Spacer()
                            HStack(spacing: 15) {
                                Button(action: {
                                    if numberOfPeople > 1 {
                                        numberOfPeople -= 1
                                    }
                                }) {
                                    Image(systemName: "minus.circle.fill")
                                        .font(.system(size: 32))
                                        .foregroundColor(.white)
                                }

                                Text("\(numberOfPeople)")
                                    .font(.system(size: 28, weight: .bold))
                                    .foregroundColor(.white)
                                    .frame(minWidth: 50)

                                Button(action: {
                                    numberOfPeople += 1
                                }) {
                                    Image(systemName: "plus.circle.fill")
                                        .font(.system(size: 32))
                                        .foregroundColor(.white)
                                }
                            }
                        }
                    }
                    .padding(.horizontal)

                    Spacer()

                    VStack(spacing: 20) {
                        VStack(spacing: 10) {
                            HStack {
                                Text("Tip Amount:")
                                    .font(.system(size: 18))
                                    .foregroundColor(.white.opacity(0.9))
                                Spacer()
                                Text("$\(tipAmount, specifier: "%.2f")")
                                    .font(.system(size: 24, weight: .bold))
                                    .foregroundColor(.white)
                            }

                            HStack {
                                Text("Total Amount:")
                                    .font(.system(size: 18))
                                    .foregroundColor(.white.opacity(0.9))
                                Spacer()
                                Text("$\(totalAmount, specifier: "%.2f")")
                                    .font(.system(size: 24, weight: .bold))
                                    .foregroundColor(.white)
                            }

                            if numberOfPeople > 1 {
                                Divider()
                                    .background(Color.white.opacity(0.5))

                                HStack {
                                    Text("Per Person:")
                                        .font(.system(size: 20, weight: .semibold))
                                        .foregroundColor(.white.opacity(0.9))
                                    Spacer()
                                    Text("$\(amountPerPerson, specifier: "%.2f")")
                                        .font(.system(size: 28, weight: .bold))
                                        .foregroundColor(.white)
                                }
                            }
                        }
                        .padding(25)
                        .background(Color.white.opacity(0.2))
                        .cornerRadius(16)

                        Button(action: {
                            billAmount = ""
                            tipPercentage = 15.0
                            numberOfPeople = 1
                        }) {
                            Text("Reset")
                                .font(.system(size: 18, weight: .semibold))
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.white.opacity(0.3))
                                .foregroundColor(.white)
                                .cornerRadius(12)
                        }
                    }
                    .padding(.horizontal)
                    .padding(.bottom, 30)
                }
            }
            .navigationBarHidden(true)
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
