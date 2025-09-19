//
//  PeopleViewModel.swift
//  A1AppsChallenge
//
//  Created by Jamerson Macedo on 19/09/25.
//
import Foundation
import SwiftUI
@Observable
@MainActor
final class PeopleViewModel{
    private(set) var allPeople: [Person] = []
    var people: [Person] = []
    var isLoading = false
    var isLoadingPage = false
    var errorMessage: String?
    
    private var currentPage = 0
    private let pageSize = 10
    
    func loadPeople() async {
        isLoading = true
        errorMessage = nil
        
        defer { isLoading = false }
        
        do {
            let peoples = try await PeopleService.shared.load()
            self.allPeople = peoples
            self.people = []
            currentPage = 0
            await loadMore()
        } catch {
            self.errorMessage = error.localizedDescription
        }
    }
    
    func loadMore() async {
        guard !isLoadingPage else { return }
        let start = currentPage * pageSize
        let end = min(start + pageSize, allPeople.count)
        guard start < end else { return }
        
        isLoadingPage = true
        
        try? await Task.sleep(nanoseconds: 1_000_000_000)
        
        let nextSlice = allPeople[start..<end]
        self.people.append(contentsOf: nextSlice)
        currentPage += 1
        
        isLoadingPage = false
    }
}
