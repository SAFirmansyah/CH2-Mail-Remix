import SwiftUI

// 1. Define the enum
enum TimeCategory: String, CaseIterable {
    case overdue = "Overdue"
    case today = "Today"
    case tomorrow = "Tomorrow"
    case twoDays = "2 Days"
    case threeDays = "3 Days"
    case fourDays = "4 Days"
    case fiveDays = "5 Days"
}

struct Categories: View {
    @Binding var selectedCategory: TimeCategory    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 10) {
                // 3. Loop through all cases of the enum
                ForEach(TimeCategory.allCases, id: \.self) { category in
                    Button {
                        selectedCategory = category
                    } label : {
                        HStack(spacing: 6) {
                            Text(category.rawValue)
                        }
                        .fontWeight(
                            selectedCategory == category ? .semibold : .thin
                        )
                        .padding(.horizontal,
                                 selectedCategory == category ? 40 : 18)
                        .padding(.vertical, 12)
                        .background(
                            selectedCategory == category ? .black : .gray.opacity(0.2)
                        )
                        .foregroundColor(
                            selectedCategory == category ? .white : .black.opacity(0.5)
                        )
                        .clipShape(Capsule())
                    }
                }
            }
            .padding(.horizontal)
        }
    }
}

#Preview {
    Categories(selectedCategory: .constant(.today))
}
