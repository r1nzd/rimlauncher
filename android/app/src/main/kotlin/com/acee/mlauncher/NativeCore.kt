package com.acee.mlauncher

object NativeCore {
    init {
        System.loadLibrary("mlauncher_core")
    }

    @JvmStatic
    external fun onTouch(edge: Int, action: Int, x: Float, y: Float, time: Long): Int
}
