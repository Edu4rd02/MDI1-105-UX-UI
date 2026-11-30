//
//  SpecialistView.swift
//  MDI1-105-project-CH14
//
//  Created by Jose Eduardo Becerra Flores on 24/11/26.
//

import SwiftUI

struct SpecialistView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 35){
                
                // Mark: -Title & Search Box
                VStack(spacing: 20){
                    Text("Find Your\nBeauty Specialist!")
                        .font(.title)
                        .bold()
                        .foregroundStyle(.white)
                        .multilineTextAlignment(.center)
                    
                    TextField("Lashes...", text: .constant(""))
                        .padding(10)
                        .background(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 4))
                        .padding(.horizontal, 80)
                }
                
                // Mark: -Categories & Top Specialist
                VStack(spacing:20){
                    // Categories
                    VStack(spacing:20){
                        HStack{
                            Text("Categories")
                                .font(.title2)
                                .bold()
                            Spacer()
                            NavigationLink(destination: CategoriesView()){
                                Text("See all")
                                    .font(.callout)
                                    .bold()
                                    .foregroundStyle(Color("BackgroundColor"))
                            }
                        }
                        
                        ScrollView(.horizontal, showsIndicators: false){
                            HStack(spacing:20){
                                CategoryCardView(
                                    icon: "eye",
                                    category: "Lashes",
                                    destination: CategoriesView()
                                )
                                
                                CategoryCardView(
                                    icon: "hand.raised",
                                    category: "Nails",
                                    destination: CategoriesView()
                                )
                                
                                CategoryCardView(
                                    icon: "wind",
                                    category: "Hair",
                                    destination: CategoriesView()
                                )
                                
                                CategoryCardView(
                                    icon: "face.smiling",
                                    category: "Facial",
                                    destination: CategoriesView()
                                )
                            }
                        }
                    }
                    
                    // Top Specialist
                    VStack(alignment: .leading,spacing:20){
                        Text("Top Specialist")
                            .font(.title2.bold())
                        
                        ScrollView(.vertical, showsIndicators: false){
                            VStack(spacing: 20){
                                ForEach(Specialist.mocks, id:\.name){ specialist in
                                    SpecialistCardView(specialist: specialist)
                                }                       
                            }
                        }
                    }
                    
                }
                .padding(30)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(Color("SurfaceColor"))
                
            } // Vstack - Main
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color("BackgroundColor"))
            
        } // NavigationStack
    } // Body
} // SpecialistView

#Preview {
    SpecialistView()
}
