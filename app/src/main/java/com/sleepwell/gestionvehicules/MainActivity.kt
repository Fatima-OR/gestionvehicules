package com.sleepwell.gestionvehicules

import android.os.Bundle
import android.widget.Button
import android.widget.EditText
import android.widget.Toast
import androidx.activity.enableEdgeToEdge
import androidx.appcompat.app.AppCompatActivity
import androidx.core.view.ViewCompat
import androidx.core.view.WindowInsetsCompat

class MainActivity : AppCompatActivity() {

    private val vehicles = mutableListOf<Vehicle>()

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()
        setContentView(R.layout.activity_main)
        ViewCompat.setOnApplyWindowInsetsListener(findViewById(R.id.main)) { v, insets ->
            val systemBars = insets.getInsets(WindowInsetsCompat.Type.systemBars())
            v.setPadding(systemBars.left, systemBars.top, systemBars.right, systemBars.bottom)
            insets
        }

        val brandEditText = findViewById<EditText>(R.id.editTextBrand)
        val modelEditText = findViewById<EditText>(R.id.editTextModel)
        val yearEditText = findViewById<EditText>(R.id.editTextYear)
        val addVehicleButton = findViewById<Button>(R.id.buttonAddVehicle)

        addVehicleButton.setOnClickListener {
            val brand = brandEditText.text.toString()
            val model = modelEditText.text.toString()
            val year = yearEditText.text.toString().toIntOrNull()

            if (brand.isNotEmpty() && model.isNotEmpty() && year != null) {
                val vehicle = Vehicle(brand, model, year)
                vehicles.add(vehicle)
                Toast.makeText(this, "Véhicule ajouté: $vehicle", Toast.LENGTH_SHORT).show()
                // Clear fields
                brandEditText.text.clear()
                modelEditText.text.clear()
                yearEditText.text.clear()
            } else {
                Toast.makeText(this, "Veuillez remplir tous les champs", Toast.LENGTH_SHORT).show()
            }
        }
    }
}