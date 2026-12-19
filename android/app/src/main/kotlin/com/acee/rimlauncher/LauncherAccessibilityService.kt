package com.acee.rimlauncher

import android.accessibilityservice.AccessibilityService
import android.view.accessibility.AccessibilityEvent

class LauncherAccessibilityService : AccessibilityService() {
    override fun onServiceConnected() {
        super.onServiceConnected()
        instance = this
    }

    override fun onAccessibilityEvent(event: AccessibilityEvent?) {
    }

    override fun onInterrupt() {
    }

    override fun onUnbind(intent: android.content.Intent?): Boolean {
        if (instance === this) instance = null
        return super.onUnbind(intent)
    }

    companion object {
        @Volatile
        private var instance: LauncherAccessibilityService? = null

        fun perform(action: Int): Boolean = instance?.performGlobalAction(action) ?: false

        fun back(): Boolean = perform(GLOBAL_ACTION_BACK)

        fun home(): Boolean = perform(GLOBAL_ACTION_HOME)

        fun recents(): Boolean = perform(GLOBAL_ACTION_RECENTS)
    }
}
