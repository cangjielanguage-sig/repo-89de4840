/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

// 计算长方体体积
func calcVolume(length!: Int64, width!: Int64, height!: Int64 = 3) {
    println("体积为：${length * width * height}")
}

main() {
    // 为height传入实参
    calcVolume(length: 3, width: 4, height: 5)

    // 不为height传入实参，使用height的默认值
    calcVolume(length: 3, width: 2)
}
