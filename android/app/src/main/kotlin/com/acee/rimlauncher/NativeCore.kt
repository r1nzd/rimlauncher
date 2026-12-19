package com.acee.rimlauncher

object NativeCore {
    init {
        System.loadLibrary("rimlauncher_core")
    }

    @JvmStatic
    external fun onTouch(edge: Int, action: Int, x: Float, y: Float, time: Long): Int
}
