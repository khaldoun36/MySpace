//
//  DetailsSection.swift
//  MySpace
//
//  Created by khaldoun alnuaimi on 11/13/25.
//

import SwiftUI

struct DetailsSection: View {
    let sectionTitle: String
    let sectionDescription: String
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(sectionTitle)
                .font(.title3)
                .fontWeight(.semibold)
            Text(sectionDescription)
                .foregroundStyle(.secondary)
        }
    }
}

#Preview {
    DetailsSection(sectionTitle: "About", sectionDescription: "Hello world")
}
