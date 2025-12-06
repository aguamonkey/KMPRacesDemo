package com.joshua.kmpracesshared

interface Platform {
    val name: String
}

expect fun getPlatform(): Platform