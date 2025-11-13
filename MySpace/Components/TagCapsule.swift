//
//  TagCapsule.swift
//  MySpace
//
//  Created by khaldoun alnuaimi on 11/13/25.
//

import SwiftUI

struct TagCapsule: View {
    let tag: String
    var body: some View {
        Text(tag)
            .foregroundStyle(.secondary)
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .background(
                Capsule()
                    .fill(Color.gray.opacity(0.075))
            )
            .overlay(
                Capsule()
                    .stroke(.black.opacity(0.1), lineWidth: 0.75)
            )
    }
}

#Preview {
    TagCapsule(tag: "SwiftUI")
}
