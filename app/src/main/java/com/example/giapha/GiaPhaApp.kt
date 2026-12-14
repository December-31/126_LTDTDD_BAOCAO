package com.example.giapha

import android.app.Application
import com.example.giapha.ui.common.TepAnh

class GiaPhaApp : Application() {
    override fun onCreate() {
        super.onCreate()
        TepAnh.donDep(this)
    }
}
