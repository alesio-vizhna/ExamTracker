//
//  ContentView.swift
//  ExamTracker
//
//  Created by Αλέσιο Βίζνα on 1/12/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            Image(systemName: "book.closed")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Τα μαθήματα μου")
            List {
                Text("Ενσωματωμένα συστήματα")
                Text("Αλγόριθμοι και πολυπλοκότητα")
                Text("Ευρυζωνικά δίκτυα")
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
