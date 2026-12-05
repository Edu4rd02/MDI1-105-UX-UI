//
//  SpecialistCardView.swift
//  MDI1-105-project-CH14
//
//  Created by Jose Eduardo Becerra Flores on 24/11/26.
//

import SwiftUI

struct SpecialistCardView: View {
    
    let specialist: Specialist
    
    @State private var isLike: Bool = false
    @State private var isExpanded: Bool = false
    
    var body: some View {
            HStack(alignment: .center){
                Image(systemName: specialist.image)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 45, height: 45)
                    .clipShape(.circle)
                    .foregroundStyle(Color("BackgroundColor"))
                    .accessibilityHidden(true)
                VStack(alignment: .leading, spacing: 3){
                    Text(specialist.name)
                        .font(.callout.bold())
                        .foregroundStyle(Color("BackgroundColor"))
                    Text(specialist.specialty)
                        .font(.footnote)
                    Text("$\(specialist.minPrice, specifier: "%.2f") - $\(specialist.maxPrice, specifier: "%.2f")")
                        .font(.footnote.bold())
                    Text(specialist.description)
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                        .lineLimit(isExpanded ? nil : 1)
                    Text(isExpanded ? "Show less" : "Read more")
                        .font(.caption)
                        .foregroundStyle(Color("BackgroundColor"))
                        .onTapGesture {
                            isExpanded.toggle()
                        }
                }
                .accessibilityElement(children: .ignore)
                .accessibilityLabel("\(specialist.name), \(specialist.specialty) specialist")
                            .accessibilityValue(
                                "Rating \(specialist.rating, specifier: "%.1f") out of 5. Price from \(specialist.minPrice, specifier: "%.2f") to \(specialist.maxPrice, specifier: "%.2f") dollars"
                            )
                
                Spacer()
                
                VStack(alignment: .trailing,spacing: 8){
                    Image(systemName: isLike ? "heart.fill" : "heart")
                        .foregroundStyle(isLike ? .red : .gray)
                        .onTapGesture {
                            isLike.toggle()
                        }
                    
                    HStack(spacing: 8){
                        Image(systemName: "star.fill")
                            .foregroundStyle(.yellow)
                        Text(String(format: "%.1f", specialist.rating))
                    }
                    .accessibilityHidden(true)
                    NavigationLink(destination: BookAppointmentView()){
                        Text("Book")
                            .font(.callout.bold())
                            .padding(.horizontal)
                            .padding(.vertical, 7)
                            .background(Color("BackgroundColor"))
                            .foregroundStyle(.white)
                            .clipShape(RoundedRectangle(cornerRadius: 10))
                    }
                    .accessibilityElement(children: .ignore)
                    .accessibilityLabel("Book with \(specialist.name)")
                    .accessibilityHint("Opens the booking screen")
                }
            }
            .padding()
            .background(.white)
            .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}

#Preview {
    SpecialistCardView(
        specialist: Specialist(
            name: "Alex",
            specialty: "Lashes",
            rating: 4.4,
            description: "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed quis ante ac dui laoreet tempus.",
            image: "person.fill",
            minPrice: 10.00,
            maxPrice: 20.00
        )
    )
}
