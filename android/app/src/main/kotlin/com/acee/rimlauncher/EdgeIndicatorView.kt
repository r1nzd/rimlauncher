package com.acee.rimlauncher

import android.content.Context
import android.graphics.Canvas
import android.graphics.Paint
import android.graphics.RectF
import android.os.Build
import android.view.View

class EdgeIndicatorView(context: Context, private val edge: Int) : View(context) {
    private val density = resources.displayMetrics.density
    private val paint = Paint(Paint.ANTI_ALIAS_FLAG).apply { color = accent(context) }
    private val rect = RectF()
    private var progress = 0f

    fun setProgress(value: Float) {
        if (value != progress) {
            progress = value
            invalidate()
        }
    }

    override fun onDraw(canvas: Canvas) {
        if (progress <= 0f) return
        val thickness = (4 + 16 * progress) * density
        val length = 64 * density
        paint.alpha = (80 + 175 * progress).toInt()
        val w = width.toFloat()
        val h = height.toFloat()
        when (edge) {
            0 -> rect.set(0f, (h - length) / 2, thickness, (h + length) / 2)
            1 -> rect.set(w - thickness, (h - length) / 2, w, (h + length) / 2)
            else -> rect.set((w - length) / 2, h - thickness, (w + length) / 2, h)
        }
        canvas.drawRoundRect(rect, thickness / 2, thickness / 2, paint)
    }

    private fun accent(context: Context): Int =
        if (Build.VERSION.SDK_INT >= 31) context.getColor(android.R.color.system_accent1_200) else 0xFFB69DF8.toInt()
}
