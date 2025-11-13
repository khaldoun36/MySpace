//
//  UserDetailView.swift
//  MySpace
//
//  Created by khaldoun alnuaimi on 11/13/25.
//

import SwiftUI

struct UserDetailView: View {
    let user: User
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 40) {
                UserHeader(name: user.name, address: user.address, tags: user.tags)

                DetailsSection(
                    sectionTitle: "Active Since",
                    sectionDescription: user.formattedDate
                )

                DetailsSection(
                    sectionTitle: "About",
                    sectionDescription: user.about
                )

                VStack(alignment: .leading, spacing: 10) {
                    Text("🌟 Friends You’ve Made")
                        .font(.title3)
                        .fontWeight(.semibold)
                    ScrollView(.horizontal) {
                        HStack {
                            ForEach(user.friends, id: \.id) { friend in

                                TagCapsule(tag: friend.name)
                            }
                        }
                    }
                    .scrollIndicators(.hidden)
                }
            }
        }
        .padding()
    }
}

#Preview {
    UserDetailView(user: User(
        id: "3",
        isActive: true,
        name: "Marcus Lee",
        age: 34,
        company: "Innova",
        email: "marcus@innova.com",
        address: "123 Innovation Blvd",
        about: "Tech enthusiast and mentor.",
        registered: .init(),
        tags: ["mentor", "leadership", "tech", "mentor", "leadership", "tech"],
        friends: [
            Friend(id: "f5", name: "Liam Park"),
            Friend(id: "f6", name: "Olivia Kim")
        ]
    ))
}
