package com.acee.rimlauncher

import android.annotation.SuppressLint
import android.app.Service
import android.content.Intent
import android.graphics.PixelFormat
import android.os.Build
import android.os.IBinder
import android.provider.Settings
import android.view.Gravity
import android.view.HapticFeedbackConstants
import android.view.MotionEvent
import android.view.View
import android.view.WindowManager

class GestureOverlayService : Service() {
    private lateinit var windowManager: WindowManager
    private val views = ArrayList<View>(3)

    override fun onBind(intent: Intent?): IBinder? = null

    override fun onCreate() {
        super.onCreate()
        windowManager = getSystemService(WINDOW_SERVICE) as WindowManager
        val density = resources.displayMetrics.density
        val thickness = (24 * density).toInt()
        val bottomHeight = (20 * density).toInt()
        val vertical = (resources.displayMetrics.heightPixels * 0.6f).toInt()
        add(0, thickness, vertical, Gravity.START or Gravity.CENTER_VERTICAL)
        add(1, thickness, vertical, Gravity.END or Gravity.CENTER_VERTICAL)
        add(2, WindowManager.LayoutParams.MATCH_PARENT, bottomHeight, Gravity.BOTTOM)
    }

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int = START_STICKY

    @SuppressLint("ClickableViewAccessibility")
    private fun add(edge: Int, width: Int, height: Int, gravity: Int) {
        val view = EdgeIndicatorView(this, edge)
        view.setOnTouchListener { v, event ->
            val packed = NativeCore.onTouch(edge, event.actionMasked, event.rawX, event.rawY, event.eventTime)
            val moving = event.actionMasked == MotionEvent.ACTION_MOVE
            view.setProgress(if (moving) ((packed shr 8) and 0xFF) / 100f else 0f)
            if ((packed shr 16) and 1 == 1) {
                v.performHapticFeedback(HapticFeedbackConstants.CONTEXT_CLICK)
            }
            if (event.actionMasked == MotionEvent.ACTION_UP) {
                when (packed and 0xFF) {
                    1 -> LauncherAccessibilityService.back()
                    2 -> LauncherAccessibilityService.home()
                    3 -> LauncherAccessibilityService.recents()
                }
            }
            true
        }
        val edgeToEdge = Settings.Secure.getInt(contentResolver, "navigation_mode", 2) != 0
        var flags = WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE or WindowManager.LayoutParams.FLAG_LAYOUT_NO_LIMITS
        if (edgeToEdge) flags = flags or WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN
        val params = WindowManager.LayoutParams(
            width,
            height,
            WindowManager.LayoutParams.TYPE_APPLICATION_OVERLAY,
            flags,
            PixelFormat.TRANSLUCENT,
        )
        params.gravity = gravity
        if (edgeToEdge && Build.VERSION.SDK_INT >= 30) {
            params.fitInsetsTypes = 0
        }
        windowManager.addView(view, params)
        views.add(view)
    }

    override fun onDestroy() {
        views.forEach { windowManager.removeView(it) }
        views.clear()
        super.onDestroy()
    }
}
