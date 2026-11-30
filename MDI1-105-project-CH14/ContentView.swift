//
//  ContentView.swift
//  MDI1-105-project-CH14
//
//  Created by Jose Eduardo Becerra Flores on 24/11/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Find Your Beauty Specialist!")
                .foregroundStyle(Color("SurfaceColor"))
                .font(.title)
                .bold()
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
