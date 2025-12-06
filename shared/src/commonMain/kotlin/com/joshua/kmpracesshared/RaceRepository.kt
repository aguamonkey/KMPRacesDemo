package com.joshua.kmpracesshared

class RaceRepository {

    suspend fun fetchRaces(): List<Race> {
        // For now, keep static data. This still exercises suspend/async interop.
        // If we have time later we can plug Ktor in here.
        return listOf(
            Race("1", "Winter Handicap", "2025-12-06T15:30:00Z", "Kempton"),
            Race("2", "Afternoon Sprint", "2025-12-06T16:05:00Z", "Wolverhampton"),
            Race("3", "Evening Chase", "2025-12-06T18:10:00Z", "Cheltenham")
        )
    }
}
