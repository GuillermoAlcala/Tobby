import SwiftUI

struct ButtonDestinationExamples: View {
    // MARK: - Section 1: Buttons Titles
    let titles1 = ["Apple", "Banana", "Cherry"]

    // MARK: - Section 2: Buttons Titles
    let titles2 = ["Apple", "Banana", "Cherry"]

    // MARK: - Section 3: Enum with cases for buttons
    enum Fruit: String, CaseIterable, Identifiable {
        case apple, banana, cherry
        var id: String { rawValue }

        var displayName: String {
            switch self {
            case .apple: return "Apple"
            case .banana: return "Banana"
            case .cherry: return "Cherry"
            }
        }
    }

    // MARK: - Section 1 State
    @State private var selectedTitleIf: String?
    @State private var showSheetIf = false

    // MARK: - Section 2 State
    @State private var selectedTitleSwitch: String?
    @State private var showSheetSwitch = false

    // MARK: - Section 3 State
    @State private var selectedFruit: Fruit?
    @State private var showSheetFruit = false

    var body: some View {
        ScrollView {
            VStack(spacing: 40) {

                // MARK: - 1. Using if on the button title to determine the destination
                VStack(spacing: 15) {
                    Text("1. Using if on Title to Determine Destination")
                        .font(.headline)
                    ForEach(titles1, id: \.self) { title in
                        Button(title) {
                            selectedTitleIf = title
                            showSheetIf = true
                        }
                    }
                }
                .sheet(isPresented: $showSheetIf) {
                    VStack(spacing: 20) {
                        Text("Using if to determine destination")
                            .font(.title2).bold()
                        if selectedTitleIf == "Apple" {
                            Text("This is the Apple sheet.")
                        } else if selectedTitleIf == "Banana" {
                            Text("This is the Banana sheet.")
                        } else if selectedTitleIf == "Cherry" {
                            Text("This is the Cherry sheet.")
                        } else {
                            Text("Unknown fruit")
                        }
                        Button("Dismiss") { showSheetIf = false }
                    }
                    .padding()
                }

                // MARK: - 2. Using switch on the button title to determine the destination
                VStack(spacing: 15) {
                    Text("2. Using switch on Title to Determine Destination")
                        .font(.headline)
                    ForEach(titles2, id: \.self) { title in
                        Button(title) {
                            selectedTitleSwitch = title
                            showSheetSwitch = true
                        }
                    }
                }
                .sheet(isPresented: $showSheetSwitch) {
                    VStack(spacing: 20) {
                        Text("Using switch to determine destination")
                            .font(.title2).bold()
                        switch selectedTitleSwitch {
                        case "Apple":
                            Text("This is the Apple sheet.")
                        case "Banana":
                            Text("This is the Banana sheet.")
                        case "Cherry":
                            Text("This is the Cherry sheet.")
                        default:
                            Text("Unknown fruit")
                        }
                        Button("Dismiss") { showSheetSwitch = false }
                    }
                    .padding()
                }

                // MARK: - 3. Using enum associated with each button
                VStack(spacing: 15) {
                    Text("3. Using enum Associated with Each Button")
                        .font(.headline)
                    ForEach(Fruit.allCases) { fruit in
                        Button(fruit.displayName) {
                            selectedFruit = fruit
                            showSheetFruit = true
                        }
                    }
                }
                .sheet(isPresented: $showSheetFruit) {
                    VStack(spacing: 20) {
                        Text("Using enum to determine destination")
                            .font(.title2).bold()
                        switch selectedFruit {
                        case .apple:
                            Text("This is the Apple sheet.")
                        case .banana:
                            Text("This is the Banana sheet.")
                        case .cherry:
                            Text("This is the Cherry sheet.")
                        case nil:
                            EmptyView()
                        }
                        Button("Dismiss") { showSheetFruit = false }
                    }
                    .padding()
                }
            }
            .padding()
        }
    }
}

#Preview {
    ButtonDestinationExamples()
}
