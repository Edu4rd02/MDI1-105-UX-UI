//
//  CategoryCardView.swift
//  MDI1-105-project-CH14
//
//  Created by Jose Eduardo Becerra Flores on 24/11/26.
//

import SwiftUI

struct CategoryCardView<Destination: View>: View {
    
    let icon: String
    let category: String
    let destination: Destination
    
    var body: some View {
        NavigationLink{
            destination
        } label: {
            VStack(spacing:10){
                Image(systemName: icon)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 30, height: 30)
                    .padding(8)
                    .background(Color("BackgroundColor"))
                    .clipShape(.circle)
                    .foregroundStyle(.white)
                
                Text(category)
                    .font(.subheadline)
                    .foregroundStyle(.black)
            }
            .frame(width: 100, height: 100)
            .background(.white)
            .clipShape(RoundedRectangle(cornerRadius: 8))
            .accessibilityElement(children: .ignore)
            .accessibilityLabel("\(category) category")
            .accessibilityHint("Opens the categories screen")
        }
    }
}

#Preview {
    CategoryCardView(
        icon: "eye",
        category: "Lashes",
        destination: CategoriesView()
    )
}
