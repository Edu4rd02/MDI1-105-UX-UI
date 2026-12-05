//
//  Specialist.swift
//  MDI1-105-project-CH14
//
//  Created by Jose Eduardo Becerra Flores on 30/11/26.
//

class Specialist {
    let name: String
    let specialty: String
    let rating: Double
    let description: String
    let image: String
    let minPrice: Double
    let maxPrice: Double
    
    init(name: String, specialty: String, rating: Double, description: String, image: String, minPrice: Double, maxPrice: Double) {
        self.name = name
        self.specialty = specialty
        self.rating = rating
        self.description = description
        self.image = image
        self.minPrice = minPrice
        self.maxPrice = maxPrice
    }
}

extension Specialist{
    static let mocks: [Specialist] = [
        Specialist(
            name: "Fernanda Murillo",
            specialty: "Lashes",
            rating: 4.7,
            description: "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed quis ante ac dui laoreet tempus.",
            image: "person.fill",
            minPrice: 10.25,
            maxPrice: 15.50
        ),
        Specialist(
            name: "Mia Smith",
            specialty: "Nails",
            rating: 4.3,
            description: "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed quis ante ac dui laoreet tempus.",
            image: "person.fill",
            minPrice: 8.00,
            maxPrice: 14.75
        ),
        Specialist(
            name: "Michel Johnson",
            specialty: "Facial",
            rating: 4.4,
            description: "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed quis ante ac dui laoreet tempus.",
            image: "person.fill",
            minPrice: 12.50,
            maxPrice: 22.00
        ),
        Specialist(
            name: "Ashley Bridges",
            specialty: "Hair",
            rating: 4.3,
            description: "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed quis ante ac dui laoreet tempus.",
            image: "person.fill",
            minPrice: 15.00,
            maxPrice: 30.25
        ),
        Specialist(
            name: "Nicole Brown",
            specialty: "Lashes",
            rating: 4.7,
            description: "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed quis ante ac dui laoreet tempus.",
            image: "person.fill",
            minPrice: 11.00,
            maxPrice: 17.50
        ),
        Specialist(
            name: "Bianca Davis",
            specialty: "Lashes",
            rating: 4.2,
            description: "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed quis ante ac dui laoreet tempus.",
            image: "person.fill",
            minPrice: 9.50,
            maxPrice: 13.75
        ),
        Specialist(
            name: "Melany Miller",
            specialty: "Lashes",
            rating: 5.0,
            description: "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed quis ante ac dui laoreet tempus.",
            image: "person.fill",
            minPrice: 13.00,
            maxPrice: 20.00
        ),
        Specialist(
            name: "Valeria Torres",
            specialty: "Nails",
            rating: 4.6,
            description: "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed quis ante ac dui laoreet tempus.",
            image: "person.fill",
            minPrice: 9.00,
            maxPrice: 16.50
        ),
        Specialist(
            name: "Camila Reyes",
            specialty: "Facial",
            rating: 4.8,
            description: "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed quis ante ac dui laoreet tempus.",
            image: "person.fill",
            minPrice: 14.00,
            maxPrice: 25.00
        )
    ]
}
