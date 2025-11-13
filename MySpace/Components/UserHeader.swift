//
//  UserHeader.swift
//  MySpace
//
//  Created by khaldoun alnuaimi on 11/13/25.
//

import SwiftUI

struct UserHeader: View {
    let name: String
    let address: String
    let tags: [String]
    var body: some View {
        HStack(alignment: .top) {
            Circle()
                .frame(width: 100, height: 100)
            VStack(alignment: .leading) {
                Text(name)
                    .font(.headline)
                Text(address)
                    .font(.body)
                    .foregroundStyle(.secondary)
                ScrollView(.horizontal) {
                    HStack {
                        ForEach(tags, id: \.self) { tag in
                            TagCapsule(tag: tag)
                        }
                    }
                }
                .scrollIndicators(.hidden)
            }
        }
    }
}

#Preview {
    UserHeader(name: "Marcus Lee", address: "123 Innovation Blvd", tags: ["mentor", "leadership", "tech", "mentor", "leadership", "tech"])
}
