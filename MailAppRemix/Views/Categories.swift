//
//  Categories.swift
//  MailAppRemix
//
//  Created by Utari Dyani Laksmi on 05/04/26.
//

import SwiftUI

struct Categories: View {
    
    @State private var selectedIndex: Int = 0
    let categories = [
        ("Today"),
        ("Tomorrow"),
        ("2 Days"),
        ("3 Days"),
        ("4 Days"),
        ("5 Days")
    ]
    
    var body: some View {
        ScrollView(.horizontal) {
            HStack(spacing: 10) {
                ForEach(categories.indices, id: \.self) { index in
                    Button {
                        selectedIndex = index
                    } label : {
                        HStack(spacing: 6) {
                            Text(categories[index])
                            
                        }
                        .fontWeight(
                            selectedIndex == index ? .semibold : .thin
                        )
                        .padding(.horizontal,
                                 selectedIndex == index ? 40 : 18)
                        .padding(.vertical, 12)
                        .background(
                            selectedIndex == index ? .black : .gray.opacity(0.2)
                            
                        )
                        .foregroundColor(
                            selectedIndex == index ?  .white  : .black.opacity(0.5)
                        )
                        .clipShape(Capsule())
                    }
                }
            }
        }
        .padding(.horizontal)
    }
}


#Preview {
    Categories()
}
