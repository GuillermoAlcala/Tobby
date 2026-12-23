//
//import SwiftUI
//
//// MARK: - MODEL
//
//struct RowDog: Identifiable {
//    var id = UUID()
//    let name: String
//    let breed: String
//    let birthDate: Date
//    let sex: String
//    let weight: Double
//    let size: String
//    let color: String
//}
//
//// MARK: - DOG INFORMATION
//
//struct DogInformation: View {
//
//    let icon: String
//    let value: String
//    let title: String
//
//    var body: some View {
//
//        VStack(spacing: 6) {
//
//            Image(systemName: icon)
//                .font(.title3)
//                .foregroundStyle(.indigo)
//
//            Text(value)
//                .font(.subheadline)
//                .fontWeight(.semibold)
//                .foregroundStyle(.primary)
//                .lineLimit(1)
//                .minimumScaleFactor(0.75)
//
//            Text(title)
//                .font(.caption)
//                .foregroundStyle(.secondary)
//        }
//        .frame(maxWidth: .infinity)
//    }
//}
//
//
//// MARK: - DOG CARD
//
//struct DogCard: View {
//
//    @Environment(\.colorScheme) private var colorScheme
//
//    let pet: RowDog
//
//    var body: some View {
//
//        VStack(spacing: 0) {
//
//            // MARK: Background Image
//
//            ZStack(alignment: .topLeading) {
//
//                Image("IMG_5328")
//                    .resizable()
//                    .scaledToFill()
//                    .frame(maxWidth: .infinity, maxHeight: .infinity)
//
//                LinearGradient(
//                    colors: [
//                        .black.opacity(0.5),
//                        .clear,
//                        .black.opacity(0.4)
//                    ],
//                    startPoint: .top,
//                    endPoint: .bottom
//                )
//
//                VStack(alignment: .leading, spacing: 5) {
//
//                    Text(pet.name)
//                        .font(.title2)
//                        .fontWeight(.bold)
//
//                    Text(pet.breed)
//                        .font(.subheadline)
//                        .fontWeight(.medium)
//                }
//                .foregroundStyle(.white)
//                .padding(18)
//
//            }
//            .frame(height: 170)
//           // .clipped()
//
//            // MARK: Dog Information
//
//            HStack(spacing: 12) {
//
//                DogInformation(
//                    icon: "scalemass",
//                    value: "\(pet.weight.formatted(.number.precision(.fractionLength(1)))) kg",
//                    title: "Peso"
//                )
//
//                DogInformation(
//                    icon: "ruler",
//                    value: pet.size,
//                    title: "Tamaño"
//                )
//
//                DogInformation(
//                    icon: "paintpalette",
//                    value: pet.color,
//                    title: "Color"
//                )
//            }
//            .padding(.vertical, 18)
//            .padding(.horizontal, 12)
//            .background(Color(uiColor: .secondarySystemGroupedBackground))
//        }
//        .clipShape(RoundedRectangle(cornerRadius: 22))
//        .shadow(
//            color: colorScheme == .dark
//                ? .black.opacity(0.4)
//                : .black.opacity(0.12),
//            radius: colorScheme == .dark ? 12 : 7,
//            y: 4
//        )
//    }
//}
//
//
//#Preview{
//    DogCard(pet: .init(name: "Tobby", breed: "Aleman", birthDate: .now, sex: "Man", weight: 1.4, size: "Small", color: "Gold"))
//}
