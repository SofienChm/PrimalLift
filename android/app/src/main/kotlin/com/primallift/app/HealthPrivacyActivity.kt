package com.primallift.app

import android.app.Activity
import android.content.ActivityNotFoundException
import android.content.Intent
import android.net.Uri
import android.os.Bundle

/**
 * Opened by Health Connect when the user asks why PrimalLift wants its
 * permission: shows the privacy policy in the browser and closes.
 */
class HealthPrivacyActivity : Activity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        try {
            startActivity(
                Intent(Intent.ACTION_VIEW, Uri.parse(getString(R.string.privacy_policy_url))),
            )
        } catch (_: ActivityNotFoundException) {
            // No browser: nothing to show.
        }
        finish()
    }
}
