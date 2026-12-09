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
        Course(name: "Τεχνολογία Λογισμικού", examDate: Calendar.current.date(from: DateComponents(year: 2026, month: 12, day: 14))!),
        Course(name: "Ψηφιακές Τηλεπικοινωνίες", examDate: Calendar.current.date(from: DateComponents(year: 2026, month: 12, day: 15))!),
        Course(name: "Τεχνητή Νοημοσύνη", examDate: Date())]
    var body: some View {
        VStack {
            Image(systemName: "book.closed")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Τα μαθήματά μου")
            List(courses, id: \.name) { course in
                VStack(alignment: .leading) {
                    Text(course.name)
                    Text(course.examDate, style: .date)
                }
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
