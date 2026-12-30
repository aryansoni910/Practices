
package com.example.myapp.biometric

import androidx.biometric.BiometricManager
import androidx.biometric.BiometricPrompt
import androidx.core.content.ContextCompat
import androidx.fragment.app.FragmentActivity


class BiometricHandler(
    private val activity: FragmentActivity
) {

    fun checkAvailability(): String {

        val manager = BiometricManager.from(activity)

        return when (
            manager.canAuthenticate(
                BiometricManager.Authenticators.BIOMETRIC_WEAK
            )
        ) {

            BiometricManager.BIOMETRIC_SUCCESS ->
                "available"

            BiometricManager.BIOMETRIC_ERROR_NO_HARDWARE ->
                "no_hardware"

            BiometricManager.BIOMETRIC_ERROR_NONE_ENROLLED ->
                "not_enrolled"

            BiometricManager.BIOMETRIC_ERROR_HW_UNAVAILABLE ->
                "unavailable"

            else -> "not_available"
        }
    }

    fun authenticate(
        onResult: (Boolean, String) -> Unit
    ) {

        val executor = ContextCompat.getMainExecutor(activity)

        val prompt = BiometricPrompt(
            activity,
            executor,

            object : BiometricPrompt.AuthenticationCallback() {

                override fun onAuthenticationSucceeded(
                    result: BiometricPrompt.AuthenticationResult
                ) {
                    onResult(true, "success")
                }

                override fun onAuthenticationFailed() {
                    // Incorrect biometric.
                    // Prompt remains active.
                }

                override fun onAuthenticationError(
                    errorCode: Int,
                    errString: CharSequence
                ) {
                    onResult(false, errString.toString())
                }
            }
        )

        val promptInfo = BiometricPrompt.PromptInfo.Builder()
            .setTitle("Verify your identity")
            .setSubtitle("Authenticate to continue")
            .setNegativeButtonText("Cancel")
            .setAllowedAuthenticators(
                BiometricManager.Authenticators.BIOMETRIC_WEAK
            )
            .build()

        prompt.authenticate(promptInfo)
    }
}
