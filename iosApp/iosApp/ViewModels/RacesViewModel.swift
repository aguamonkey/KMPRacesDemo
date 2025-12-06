//
//  RacesViewModel.swift
//  iosApp
//
//  Created by Joshua Browne on 06/12/2025.
//

import Foundation
import Combine

@MainActor
final class RacesViewModel: ObservableObject {
    @Published var races: [Race] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?

    private let client: KMPRacesClient

    init(client: KMPRacesClient = KMPRacesClient()) {
        self.client = client
    }

    func load() async {
        isLoading = true
        errorMessage = nil

        do {
            let fetched = try await client.fetchRaces()
            self.races = fetched
        } catch {
            self.errorMessage = error.localizedDescription
        }

        isLoading = false
    }
}
