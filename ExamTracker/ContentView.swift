//
//  ContentView.swift
//  ExamTracker
//
//  Created by Αλέσιο Βίζνα on 1/12/26.
//

import SwiftUI

struct ContentView: View {
    let courses = [
        Course(name: "Ενσωματωμένα συστήματα", examDate: Date()),
        Course(name: "Αλγόριθμοι και Πολυπλοκότητα", examDate: Date()),
        Course(name: "Ευρυζωνικά δίκτυα", examDate: Date()),
        Course(name: "Τεχνολογία Λογισμικού", examDate: Date()),
        Course(name: "Ψηφιακές Τηλεπικοινωνίες", examDate: Date()),
        Course(name: "Τεχνητή Νοημοσύνη", examDate: Date())]
    var body: some View {
        VStack {
            Image(systemName: "book.closed")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Τα μαθήματα μου")
            List(courses, id: \.name) { course in
                Text(course.name)
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
