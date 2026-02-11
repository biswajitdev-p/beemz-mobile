package com.elaunch.permission_manager

internal fun interface ErrorCallback {
    fun onError(errorCode: String, errorDescription: String?)
}

