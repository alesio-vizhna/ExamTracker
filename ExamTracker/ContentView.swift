//
//  ContentView.swift
//  ExamTracker
//
//  Created by Αλέσιο Βίζνα on 1/12/26.
//

import SwiftUI

struct ContentView: View {
    // Προσωρινές ημερομηνίες για τα μαθήματα εκτός προόδων. θα αλλάξουν όταν βγει το πρόγραμμα.
    let courses = [
        Course(name: "Ενσωματωμένα συστήματα", examDate: Calendar.current.date(from: DateComponents(year: 2027, month: 1, day: 18))!),
        Course(name: "Αλγόριθμοι και Πολυπλοκότητα", examDate: Calendar.current.date(from: DateComponents(year: 2027, month: 1, day: 22))!),
        Course(name: "Ευρυζωνικά δίκτυα", examDate: Calendar.current.date(from: DateComponents(year: 2027, month: 1, day: 30))!),
        Course(name: "Τεχνολογία Λογισμικού", examDate: Calendar.current.date(from: DateComponents(year: 2026, month: 12, day: 14))!),
        Course(name: "Ψηφιακές Τηλεπικοινωνίες", examDate: Calendar.current.date(from: DateComponents(year: 2026, month: 12, day: 15))!),
        Course(name: "Τεχνητή Νοημοσύνη", examDate: Calendar.current.date(from: DateComponents(year: 2027, month: 2, day: 3))!)]
    var body: some View {
        VStack {
            Image(systemName: "book.closed")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Τα μαθήματά μου")
            List(courses.sorted(by: { first, second in first.examDate < second.examDate }), id: \.name) { course in
                VStack(alignment: .leading) {
                    Text(course.name)
                        .font(.headline)
                    Text(course.examDate, style: .date)
                        .foregroundStyle(.secondary)
                    let days = Calendar.current.dateComponents([.day], from: Calendar.current.startOfDay(for: Date()), to: course.examDate).day!
                    if days < 0 {
                        Text("Η εξέταση έχει ολοκληρωθεί")
                            .foregroundStyle(.secondary)
                    } else {
                        Text("Σε \(days) ημέρες")
                        
                            .foregroundStyle(.secondary)
                    }
                }
            }
        }
        .padding()
        .environment(\.locale, Locale(identifier: "el_GR"))
    }
}

#Preview {
    ContentView()
}
