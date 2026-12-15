package com.example.giapha.data.supabase

import com.example.giapha.data.ChieuQuanHe
import com.example.giapha.data.KetQuaTim
import com.example.giapha.data.Kq
import com.example.giapha.data.QuanHeChaMeCuaO
import com.example.giapha.model.LoaiQuanHe
import io.github.jan.supabase.SupabaseClient
import io.github.jan.supabase.postgrest.postgrest
import kotlinx.serialization.json.buildJsonObject
import kotlinx.serialization.json.put
import java.time.LocalDate

internal class ChaMeSupabase(private val client: SupabaseClient) {

    suspend fun quanHeChaMeCua(idO: Int): Kq<QuanHeChaMeCuaO> = goiMayChu {
        val dto = client.postgrest
            .rpc("quan_he_cha_me_cua", buildJsonObject { put("p_id_o", idO) })
            .decodeAs<QuanHeChaMeCuaODto>()
        Kq.Ok(dto.thanhModel())
    }

    suspend fun timUngVien(idO: Int, chieu: ChieuQuanHe, tuKhoa: String): Kq<List<KetQuaTim>> = goiMayChu {
        val ds = client.postgrest
            .rpc("tim_ung_vien_cha_me", buildJsonObject {
                put("p_id_o", idO)
                put("p_chieu", chieu.db())
                put("p_tu_khoa", tuKhoa)
            })
            .decodeAs<List<KetQuaTimDto>>()
        Kq.Ok(ds.map { it.thanhModel() })
    }

    suspend fun them(
        idO: Int, chieu: ChieuQuanHe, idNguoiKia: Int, loai: LoaiQuanHe, ngayXacLap: LocalDate?
    ): Kq<Unit> = goiMayChu {
        client.postgrest.rpc("them_quan_he_cha_me", buildJsonObject {
            put("p_id_o", idO)
            put("p_chieu", chieu.db())
            put("p_id_nguoi_kia", idNguoiKia)
            put("p_loai", loai.db)
            put("p_ngay_xac_lap", ngayXacLap?.toString())
        })
        Kq.Ok(Unit)
    }

    suspend fun sua(idCon: Int, idPhuHuynh: Int, loai: LoaiQuanHe, ngayXacLap: LocalDate?): Kq<Unit> = goiMayChu {
        client.postgrest.rpc("sua_quan_he_cha_me", buildJsonObject {
            put("p_id_con", idCon)
            put("p_id_phu_huynh", idPhuHuynh)
            put("p_loai", loai.db)
            put("p_ngay_xac_lap", ngayXacLap?.toString())
        })
        Kq.Ok(Unit)
    }

    suspend fun xoa(idCon: Int, idPhuHuynh: Int): Kq<Unit> = goiMayChu {
        client.postgrest.rpc("xoa_quan_he_cha_me", buildJsonObject {
            put("p_id_con", idCon)
            put("p_id_phu_huynh", idPhuHuynh)
        })
        Kq.Ok(Unit)
    }

    private fun ChieuQuanHe.db() = when (this) {
        ChieuQuanHe.LA_CON -> "LaCon"
        ChieuQuanHe.LA_PHU_HUYNH -> "LaPhuHuynh"
    }
}
