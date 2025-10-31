//
//----------------------------------------------
// Original project: TabView Enhancements
// by  Stewart Lynch on 2025-08-03
//
// Follow me on Mastodon: https://iosdev.space/@StewartLynch
// Follow me on Threads: https://www.threads.net/@stewartlynch
// Follow me on Bluesky: https://bsky.app/profile/stewartlynch.bsky.social
// Follow me on X: https://x.com/StewartLynch
// Follow me on LinkedIn: https://linkedin.com/in/StewartLynch
// Email: slynch@createchsol.com
// Subscribe on YouTube: https://youTube.com/@StewartLynch
// Buy me a ko-fi:  https://ko-fi.com/StewartLynch
//----------------------------------------------
// Copyright © 2025 CreaTECH Solutions. All rights reserved.


import SwiftUI

struct PeopleListView: View {
    @EnvironmentObject var manager: DataManager
    @SceneStorage("selectedTab") var selectedTab: Int = 0
    @State private var newPerson = ""
    @FocusState private var isFocused: Bool
    var body: some View {
        NavigationStack {
            List(manager.filteredList.sorted(), id: \.self) { person in
                Text(person)
            }
            .onAppear {
                manager.filter = ""
            }
            .listStyle(.plain)
            .navigationTitle("People List")
            .isSearchable(selectedTab: selectedTab, $manager.filter)
            .safeAreaInset(edge: .bottom) {
                if selectedTab == 0 {
                    HStack {
                        TextField("New Person", text: $newPerson)
                            .focused($isFocused)
                            .padding()
                            .submitLabel(.done)
                            .glassEffect()
                            .onSubmit {
                                addPerson()
                            }
                        
                        Button {
                            addPerson()
                        } label: {
                            Image(systemName: "checkmark")
                                .font(.system(size: 36))
                                .frame(width: 60, height: 60)
                        }
                        .buttonStyle(.plain)
                        .glassEffect()
                        .disabled(newPerson.isEmpty)
                    }
                    .padding()
                }
            }
            
        }
    }
    
    func addPerson() {
        if !newPerson.isEmpty {
            withAnimation {
                manager.addPerson(newPerson)
                newPerson = ""
                isFocused = false
            }
        }
    }
    
}

#Preview {
    PeopleListView()
        .environmentObject(DataManager())
}

struct IsSearchable: ViewModifier {
    let selectedTab: Int
    @Binding var filter: String
    
    func body(content: Content) -> some View {
        if selectedTab == 3 {
            content
                .searchable(text: $filter)
        } else {
            content
        }
        
    }

}

extension View {
    func isSearchable(selectedTab: Int, _ filter: Binding<String>) -> some View {
        modifier(IsSearchable(selectedTab: selectedTab, filter: filter))
    }
}

