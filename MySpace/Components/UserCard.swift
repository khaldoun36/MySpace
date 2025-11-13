//
//  UserCard.swift
//  MySpace
//
//  Created by khaldoun alnuaimi on 11/12/25.
//

import SwiftUI

struct UserCard: View {
    let user: User
    var body: some View {
        HStack {
            ZStack(alignment: .topTrailing) {
                Circle()
                    .frame(width: 64, height: 64)
                Circle()
                    .fill(user.isActive ? Color.green : Color.red)
                    .frame(width: 16, height: 16)
                    .overlay(
                        Circle()
                            .stroke(Color.white, lineWidth: 2)
                    )
            }
            VStack(alignment: .leading) {
                Text(user.name)
                    .font(.headline)
                Link(destination: URL(string: "mailto:\(user.email)")!) {
                    Text(user.email)
                        .font(.subheadline)
                        .foregroundStyle(.blue)
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
