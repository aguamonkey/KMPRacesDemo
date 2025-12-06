package com.joshua.kmpracesshared

// If you later add kotlinx.serialization, we can annotate this with @Serializable
data class Race(
    val id: String,
    val name: String,
    val startTime: String,
    val venue: String? = null
)
