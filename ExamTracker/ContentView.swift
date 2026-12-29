//
//  ContentView.swift
//  ExamTracker
//
//  Created by Αλέσιο Βίζνα on 1/12/26.
//

import SwiftUI

struct ContentView: View {
    // Προσωρινά: ώρες από την εξεταστική 2025-26, δοκιμαστικές αίθουσες.
    let courses = [
        Course(name: "Ενσωματωμένα συστήματα", examDate: Calendar.current.date(from: DateComponents(year: 2027, month: 1, day: 26, hour: 15))!, room: "Δοκιμαστική 1"),
        Course(name: "Αλγόριθμοι και Πολυπλοκότητα", examDate: Calendar.current.date(from: DateComponents(year: 2027, month: 1, day: 19, hour: 12))!, room: "Δοκιμαστική 2"),
        Course(name: "Ευρυζωνικά δίκτυα", examDate: Calendar.current.date(from: DateComponents(year: 2027, month: 1, day: 22, hour: 9))!, room: "Δοκιμαστική 3"),
        Course(name: "Τεχνολογία Λογισμικού", examDate: Calendar.current.date(from: DateComponents(year: 2027, month: 2, day: 1, hour: 9))!, room: "Δοκιμαστική 4"),
        Course(name: "Ψηφιακές Τηλεπικοινωνίες", examDate: Calendar.current.date(from: DateComponents(year: 2027, month: 2, day: 4, hour: 15))!, room: "Δοκιμαστική 5"),
        Course(name: "Τεχνητή Νοημοσύνη", examDate: Calendar.current.date(from: DateComponents(year: 2027, month: 2, day: 3, hour: 15))!, room: "Δοκιμαστική 6")]
    var body: some View {
        VStack {
            HStack {
                Image(systemName: "graduationcap.fill")
                    .imageScale(.large)
                    .foregroundStyle(.tint)
                Text("Οι εξετάσεις μου")
                    .font(.title2)
                    .bold()
            }
            .padding(.trailing, 40)
            List(courses.sorted(by: { first, second in first.examDate < second.examDate }), id: \.name) { course in
                HStack {
                    VStack(alignment: .leading) {
                        Text(course.name)
                            .font(.headline)
                        HStack {
                            Text("📍")
                                .frame(width: 22)
                            Text(course.room)
                        }
                        .font(.subheadline)
                        .bold()
                        HStack {
                            Image(systemName: "calendar")
                                .frame(width: 22)
                            Text(course.examDate, style: .date)
                        }
                        .foregroundStyle(.secondary)
                        TimelineView(.periodic(from: .now, by: 1)) { context in
                            let days = Calendar.current.dateComponents([.day], from: Calendar.current.startOfDay(for: context.date), to: course.examDate).day!
                            let left = Calendar.current.dateComponents([.day, .hour, .minute, .second], from: context.date, to: course.examDate)
                            HStack {
                                Image(systemName: "hourglass")
                                    .frame(width: 22)
                                if course.examDate <= context.date {
                                    Text("Η εξέταση έχει ολοκληρωθεί")
                                } else if left.day! < 1 && left.hour! < 1 && left.minute! < 1 {
                                    Text("Σε \(left.second!) \(left.second! == 1 ? "δευτερόλεπτο" : "δευτερόλεπτα")")
                                } else if left.day! < 1 && left.hour! < 1 {
                                    Text("Σε \(left.minute!) \(left.minute! == 1 ? "λεπτό" : "λεπτά")")
                                } else if left.day! < 1 {
                                    Text("Σε \(left.hour!) \(left.hour! == 1 ? "ώρα" : "ώρες") και \(left.minute!) \(left.minute! == 1 ? "λεπτό" : "λεπτά")")
                                } else if left.day! < 3 {
                                    Text("Σε \(left.day!) \(left.day! == 1 ? "ημέρα" : "ημέρες") και \(left.hour!) \(left.hour! == 1 ? "ώρα" : "ώρες")")
                                } else {
                                    Text("Σε \(days) ημέρες")
                                }
                            }
                            .foregroundStyle(.secondary)
                        }
                    }
                    Spacer()
                    Text(course.examDate, style: .time)
                        .bold()
                        .foregroundStyle(.blue)
                }
            }
        }
        .padding()
        .background(Color(.systemGroupedBackground))
        .environment(\.locale, Locale(identifier: "el_GR"))
    }
}

#Preview {
    ContentView()
}
