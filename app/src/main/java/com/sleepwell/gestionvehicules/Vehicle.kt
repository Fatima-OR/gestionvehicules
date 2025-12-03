package com.sleepwell.gestionvehicules

import androidx.annotation.Keep

@Keep
data class Vehicle(
    val brand: String,
    val model: String,
    val year: Int
)