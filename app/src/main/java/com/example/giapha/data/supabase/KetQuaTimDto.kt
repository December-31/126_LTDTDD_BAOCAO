package com.example.giapha.data.supabase

import com.example.giapha.data.KetQuaTim
import kotlinx.serialization.SerialName
import kotlinx.serialization.Serializable

@Serializable
internal data class KetQuaTimDto(
    @SerialName("id_o") val idO: Int,
    @SerialName("ho_ten") val hoTen: String,
    @SerialName("ngu_canh") val nguCanh: String,
    @SerialName("so_hon_nhan") val soHonNhan: Int = 0,
    val anh: AvatarDto? = null
) {
    fun thanhModel() = KetQuaTim(
        idO = idO,
        hoTen = hoTen,
        nguCanh = nguCanh,
        soHonNhan = soHonNhan,
        anh = anh?.thanhModel()
    )
}
