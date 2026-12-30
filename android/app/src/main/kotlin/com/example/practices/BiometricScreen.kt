package com.example.practices

import androidx.compose.foundation.layout.*
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.Fingerprint
import androidx.compose.material3.*
import androidx.compose.runtime.Composable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.unit.dp

@Composable
fun BiometricScreen(
    availability: String,
    onAuthenticate: () -> Unit,
    authenticated: Boolean
) {
    Column(
        modifier = Modifier
            .fillMaxSize()
            .padding(24.dp),
        horizontalAlignment = Alignment.CenterHorizontally,
        verticalArrangement = Arrangement.Center
    ) {
        Icon(
            imageVector = Icons.Default.Fingerprint,
            contentDescription = "Fingerprint",
            modifier = Modifier.size(100.dp),
            tint = Color(0xFF267C5D)
        )

        Spacer(modifier = Modifier.height(20.dp))

        Text(
            text = "Biometric Authentication",
            style = MaterialTheme.typography.headlineSmall
        )

        Spacer(modifier = Modifier.height(12.dp))

        Text(
            text = when {
                authenticated -> "Authentication successful"
                availability == "available" -> "Biometric is available"
                else -> "Biometric: $availability"
            }
        )

        Spacer(modifier = Modifier.height(30.dp))

        Button(
            onClick = onAuthenticate,
            enabled = availability == "available" && !authenticated
        ) {
            Text("Authenticate")
        }
    }
}