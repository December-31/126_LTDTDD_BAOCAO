package com.example.giapha.data.supabase

import com.example.giapha.data.ChiTietO
import com.example.giapha.data.Kq
import com.example.giapha.model.OThanhVien
import io.github.jan.supabase.SupabaseClient
import io.github.jan.supabase.postgrest.postgrest
import kotlinx.serialization.json.buildJsonObject
import kotlinx.serialization.json.put
import java.time.LocalDate

internal class ChiTietOSupabase(private val client: SupabaseClient) {

    suspend fun chiTietO(idO: Int): Kq<ChiTietO> = goiMayChu {
        val dto = client.postgrest
            .rpc("chi_tiet_o", buildJsonObject { put("p_id_o", idO) })
            .decodeAs<ChiTietODto>()
        Kq.Ok(dto.thanhModel())
    }

    suspend fun datTuVong(idO: Int, conSong: Boolean, ngayMat: LocalDate?): Kq<OThanhVien> = goiMayChu {
        val dto = client.postgrest
            .rpc("dat_tu_vong", buildJsonObject {
                put("p_id_o", idO)
                put("p_con_song", conSong)
                put("p_ngay_mat", ngayMat?.toString())
            })
            .decodeAs<OThanhVienDto>()
        Kq.Ok(dto.thanhModel())
    }

    suspend fun datTruongToc(idO: Int, laTruongToc: Boolean): Kq<OThanhVien> = goiMayChu {
        val dto = client.postgrest
            .rpc("dat_truong_toc", buildJsonObject {
                put("p_id_o", idO)
                put("p_la_truong_toc", laTruongToc)
            })
            .decodeAs<OThanhVienDto>()
        Kq.Ok(dto.thanhModel())
    }
}
