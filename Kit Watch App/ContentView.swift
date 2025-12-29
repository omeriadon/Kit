//
//  ContentView.swift
//  Kit Watch App
//
//  Created by Adon Omeri on 27/12/2025.
//

import SwiftUI

enum UtilityType: String, Identifiable, CaseIterable {
    case metronome

    var id: String { rawValue }

    var symbol: String {
        switch self {
        case .metronome:
            "metronome"
        }
    }

    @ViewBuilder
    func view() -> some View {
        switch self {
        case .metronome: MetronomeView()
        }
    }
}

struct ContentView: View {
    var body: some View {
        NavigationStack {
            List(UtilityType.allCases) { utility in
                NavigationLink {
                    utility.view()
                        .navigationTitle(utility.id.capitalized)
                } label: {
                    Label(utility.rawValue.capitalized, systemImage: utility.symbol)
                        .labelIconToTitleSpacing(20)
                        .padding(.leading, 7)
                }
            }
            .navigationTitle("Kit")
            .padding(.horizontal, 4)
        }
    }
}

#Preview {
    ContentView()
}
