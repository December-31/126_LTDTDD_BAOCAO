package com.example.giapha.data

import com.example.giapha.data.supabase.SupabaseKho

object DichVu {
    /** Kho dữ liệu bất đồng bộ (suspend) nói chuyện với Supabase mà mọi màn hình dùng. */
    val kho: KhoDuLieu by lazy { SupabaseKho() }
}
