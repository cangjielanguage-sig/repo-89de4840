/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

func greatestCommonDivisor(a: Int64, b: Int64) {
    var m = a
    var n = b

    // 如果m大于n，则交换m和n的值
    if (m > n) {
        var temp = m
        m = n
        n = temp
    }

    // 在m，m - 1，……，1之间搜索m和n的最大公约数
    for (i in m..=1 : -1) {
        if (m % i == 0 && n % i == 0) {
            println("${a}和${b}的最大公约数为：${i}")
            break
        }
    }
}

main() {
    greatestCommonDivisor(105, 30)
}
