//
//  PeopleResponse.swift
//  A1AppsChallenge
//
//  Created by Jamerson Macedo on 19/09/25.
//
import SwiftUI

struct ContentView: View {
    @State private var viewModel = PeopleViewModel()
    @State private var showingError = false
    
    var body: some View {
        NavigationStack {
            Group {
                if viewModel.isLoading && viewModel.people.isEmpty {
                    ProgressView("Loading Peoples").progressViewStyle(.circular)
                        .tint(.pink)
                        .scaleEffect(2)
                } else {
                    ScrollView {
                        LazyVStack(spacing: 16) {
                            ForEach(viewModel.people) { person in
                                PersonRow(person: person)
                                    .onAppear {
                                        if person.id == viewModel.people.last?.id {
                                            Task {
                                                await viewModel.loadMore()
                                            }
                                        }
                                    }
                            }
                            if viewModel.isLoadingPage {
                                ProgressView()
                                    .padding()
                            }
                        }
                        .padding()
                    }
                }
            }
            .navigationTitle("Summer")
            .alert("Erro", isPresented: $showingError, actions: {
                Button("OK", role: .cancel) {}
            }, message: {
                Text(viewModel.errorMessage ?? "Unknown Error")
            })
            .task {
                await loadData()
            }
        }
    }
    
    @MainActor
    private func loadData() async {
        await viewModel.loadPeople()
        if viewModel.errorMessage != nil {
            showingError = true
        }
    }
}

#Preview {
    NavigationStack{
        ContentView()
    }
}
