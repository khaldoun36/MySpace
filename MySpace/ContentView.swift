//
//  ContentView.swift
//  MySpace
//
//  Created by khaldoun alnuaimi on 11/12/25.
//

import SwiftUI

struct ContentView: View {
    @State private var users = [User]()
    @State private var path = [User]()

    var body: some View {
        NavigationStack(path: $path) {
            List {
                ForEach(users, id: \.id) { user in
                    NavigationLink(value: user) {
                        UserCard(user: user)
                    }
                    .listRowSeparator(.hidden)
                    .listRowBackground(Color.clear)
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 20)
                            .fill(.gray.opacity(0.075))
                            .overlay(
                                RoundedRectangle(cornerRadius: 20)
                                    .stroke(.black.opacity(0.2), lineWidth: 0.75)
                            )
                    )
                }
            }
            .task {
                await loadData()
            }
            .navigationDestination(for: User.self) { user in
                UserDetailView(user: user)
            }
            .listStyle(.plain)
            .scrollContentBackground(.hidden)
            .navigationTitle("MySpace")
        }
    }

    func loadData() async {
//        store endpoint
        let endpoint = "https://www.hackingwithswift.com/samples/friendface.json"

//        access url
        guard let url = URL(string: endpoint) else {
            print("Invalid URL")
            return
        }

//        now we fetch the data
        do {
//            this step is for fetching the data
            let (data, _) = try await URLSession.shared.data(from: url)

//            define a decoder
            let decoder = JSONDecoder()
            decoder.dateDecodingStrategy = .iso8601

            let decodedData = try? decoder.decode([User].self, from: data)

            if let decodedData {
                users = decodedData
            }
        }
        catch {
            print("Failed to fetch data: \(error.localizedDescription)")
        }
    }
}

#Preview {
    ContentView()
}
