package com.example.giapha.data.supabase

import com.example.giapha.data.DongQuanHeChaMe
import com.example.giapha.data.QuanHeChaMeCuaO
import com.example.giapha.model.LoaiQuanHe
import kotlinx.serialization.SerialName
import kotlinx.serialization.Serializable
import java.time.LocalDate

@Serializable
internal data class QuanHeChaMeCuaODto(
    val o: OThanhVienDto,
    @SerialName("cha_me") val chaMe: List<DongQuanHeChaMeDto> = emptyList(),
    val con: List<DongQuanHeChaMeDto> = emptyList()
) {
    fun thanhModel() = QuanHeChaMeCuaO(
        o = o.thanhModel(),
        chaMe = chaMe.map { it.thanhModel() },
        con = con.map { it.thanhModel() }
    )
}

@Serializable
internal data class DongQuanHeChaMeDto(
    @SerialName("id_nguoi") val idNguoi: Int,
    @SerialName("ho_ten") val hoTen: String,
    @SerialName("con_song") val conSong: Boolean = true,
    val loai: String,
    @SerialName("ngay_xac_lap") val ngayXacLap: String? = null,
    val anh: AvatarDto? = null
) {
    fun thanhModel() = DongQuanHeChaMe(
        idNguoi = idNguoi,
        hoTen = hoTen,
        conSong = conSong,
        loai = LoaiQuanHe.fromDb(loai),
        ngayXacLap = ngayXacLap?.let { LocalDate.parse(it) },
        anh = anh?.thanhModel()
    )
}
