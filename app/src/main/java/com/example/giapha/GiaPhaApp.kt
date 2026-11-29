package com.example.giapha

import android.app.Application
import com.example.giapha.ui.common.AnhFile

class GiaPhaApp : Application() {
    override fun onCreate() {
        super.onCreate()
        AnhFile.donDep(this)
    }
}