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
    
    // MARK: - Section 1 State: The title selected for showing sheet
    @State private var selectedTitleIf: String?
    
    // MARK: - Section 2 State: The title selected for showing sheet
    @State private var selectedTitleSwitch: String?
    
    // MARK: - Section 3 State: The enum value selected for showing sheet
    @State private var selectedFruit: Fruit?
    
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
                        }
                    }
                }
                .sheet(item: $selectedTitleIf) { title in
                    // Show different text depending on title using if
                    VStack(spacing: 20) {
                        Text("Using if to determine destination")
                            .font(.title2)
                            .bold()
                        if title == "Apple" {
                            Text("This is the Apple sheet.")
                        } else if title == "Banana" {
                            Text("This is the Banana sheet.")
                        } else if title == "Cherry" {
                            Text("This is the Cherry sheet.")
                        } else {
                            Text("Unknown fruit")
                        }
                        Button("Dismiss") {
                            selectedTitleIf = nil
                        }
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
                        }
                    }
                }
                .sheet(item: $selectedTitleSwitch) { title in
                    // Show different text depending on title using switch
                    VStack(spacing: 20) {
                        Text("Using switch to determine destination")
                            .font(.title2)
                            .bold()
                        switch title {
                        case "Apple":
                            Text("This is the Apple sheet.")
                        case "Banana":
                            Text("This is the Banana sheet.")
                        case "Cherry":
                            Text("This is the Cherry sheet.")
                        default:
                            Text("Unknown fruit")
                        }
                        Button("Dismiss") {
                            selectedTitleSwitch = nil
                        }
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
                        }
                    }
                }
                .sheet(item: $selectedFruit) { fruit in
                    // Show sheet depending on enum case
                    VStack(spacing: 20) {
                        Text("Using enum to determine destination")
                            .font(.title2)
                            .bold()
                        switch fruit {
                        case .apple:
                            Text("This is the Apple sheet.")
                        case .banana:
                            Text("This is the Banana sheet.")
                        case .cherry:
                            Text("This is the Cherry sheet.")
                        }
                        Button("Dismiss") {
                            selectedFruit = nil
                        }
                    }
                    .padding()
                }
            }
            .padding()
        }
    }
}

struct ButtonDestinationExamples_Previews: PreviewProvider {
    static var previews: some View {
        ButtonDestinationExamples()
    }
}
