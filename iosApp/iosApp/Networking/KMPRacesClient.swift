//
//  KMPRacesClient.swift
//  iosApp
//
//  Created by Joshua Browne on 06/12/2025.
//

import Foundation
import Shared   // ✅ capital S, as you discovered

struct KMPRacesClient {
    private let repository = RaceRepository()

    func fetchRaces() async throws -> [Race] {
        // Kotlin suspend fun appears as async in Swift and returns a native Swift `[Race]`-like type
        let kotlinRaces = try await repository.fetchRaces()

        // If your Kotlin `Race` class and Swift `Race` struct have the same name,
        // Xcode may still treat them as different types under the hood, so we map explicitly.
        return kotlinRaces.map { kRace in
            Race(
                id: kRace.id,
                name: kRace.name,
                startTime: kRace.startTime,
                venue: kRace.venue
            )
        }
    }
}
