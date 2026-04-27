import SwiftUI


enum TimeCategories: String, CaseIterable {
    // 1. Define the enum
    case overdue = "Overdue"
    
    case today = "Today"
    case tomorrow = "Tomorrow"
    case twoDays = "2 Days"
    case threeDays = "3 Days"
    case moreThanThreeDays = "Later"
}

struct Categories: View {
    @Binding var selectedCategory: TimeCategories
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 10) {
                // 3. Loop through all cases of the enum
                ForEach(TimeCategories.allCases, id: \.self) { category in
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
                            selectedCategory == category ? .secondary : .quinary
                        )
                        .foregroundColor(
                            selectedCategory == category ? .primary : .secondary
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
