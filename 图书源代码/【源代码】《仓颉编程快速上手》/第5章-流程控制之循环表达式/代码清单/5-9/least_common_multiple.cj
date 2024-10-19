/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

main() {
    var m = 105
    var n = 30

    // 如果m小于n，则交换m和n的值
    if (m < n) {
        var temp = m
        m = n
        n = temp
    }

    // 在m，2m，……，nm之间搜索m和n的最小公倍数
    for (i in m..=n * m : m) {
        if (i % n == 0) {
            println("${m}和${n}的最小公倍数为：${i}")
            break
        }
    }
}
