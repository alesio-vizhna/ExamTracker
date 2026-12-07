//
//  ContentView.swift
//  ExamTracker
//
//  Created by Αλέσιο Βίζνα on 1/12/26.
//

import SwiftUI

struct ContentView: View {
    let courses = ["Ενσωματωμένα συστήματα", "Αλγόριθμοι και Πολυπλοκότητα", "Ευρυζωνικά δίκτυα", "Τεχνολογία Λογισμικού", "Ψηφιακές Τηλεπικοινωνίες", "Τεχνητή Νοημοσύνη"]
    var body: some View {
        VStack {
            Image(systemName: "book.closed")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Τα μαθήματα μου")
            List(courses, id: \.self) { course in
                Text(course)
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
