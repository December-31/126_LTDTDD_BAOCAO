package com.example.giapha

import android.app.Application


class GiaPhaApp : Application() {
    override fun onCreate() {
        super.onCreate()
        AnhFile.donDep(this)
    }
}