//
//  SpecialistCardView.swift
//  MDI1-105-project-CH14
//
//  Created by Jose Eduardo Becerra Flores on 24/11/26.
//

import SwiftUI

struct SpecialistCardView: View {
    
    let specialist: Specialist
    
    var body: some View {
            HStack(alignment: .center){
                Image(systemName: specialist.image)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 45, height: 45)
                    .clipShape(.circle)
                    .foregroundStyle(Color("BackgroundColor"))
                VStack(alignment: .leading, spacing: 3){
                    Text(specialist.name)
                        .font(.callout.bold())
                        .foregroundStyle(Color("BackgroundColor"))
                    Text(specialist.specialty)
                        .font(.footnote)
                    Text("$\(specialist.minPrice, specifier: "%.2f") - $\(specialist.maxPrice, specifier: "%.2f")")
                        .font(.footnote.bold())
                }
                
                Spacer()
                
                VStack(spacing: 8){
                    HStack(spacing: 8){
                        Image(systemName: "star.fill")
                            .foregroundStyle(.yellow)
                        Text(String(format: "%.1f", specialist.rating))
                    }
                    NavigationLink(destination: BookAppointmentView()){
                        Text("Book")
                            .font(.callout.bold())
                            .padding(.horizontal)
                            .padding(.vertical, 7)
                            .background(Color("BackgroundColor"))
                            .foregroundStyle(.white)
                            .clipShape(RoundedRectangle(cornerRadius: 10))
                    }
                }
            }
            .frame(width: 342, height: 80)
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
            image: "person.fill",
            minPrice: 10.00,
            maxPrice: 20.00
        )
    )
}
