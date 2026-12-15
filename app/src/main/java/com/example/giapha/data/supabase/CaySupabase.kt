package com.example.giapha.data.supabase

import com.example.giapha.data.DuLieuCay
import com.example.giapha.data.Kq
import io.github.jan.supabase.SupabaseClient
import io.github.jan.supabase.postgrest.postgrest
import kotlinx.serialization.json.buildJsonObject
import kotlinx.serialization.json.put

/**
 * Phần cây gia phả của SupabaseKho (GD-06). Một lời gọi RPC du_lieu_cay lấy cả không gian, vai trò của mình,
 * các Ô, quan hệ cha/mẹ, hôn nhân và ảnh đang dùng; bố cục vẫn tính trên máy (BoCucCay).
 * Server kiểm tra: đã đăng nhập, tài khoản chưa bị khóa, là thành viên đang hoạt động, Khách tạm không vào không gian riêng tư.
 */
internal class CaySupabase(private val client: SupabaseClient) {

    suspend fun duLieuCay(idKhongGian: Int): Kq<DuLieuCay> = goiMayChu {
        val dto = client.postgrest
            .rpc("du_lieu_cay", buildJsonObject { put("p_id_khong_gian", idKhongGian) })
            .decodeAs<DuLieuCayDto>()
        AnhMayChu.taiTruoc(client, dto.duongAnh())
        Kq.Ok(dto.thanhModel())
    }
}
