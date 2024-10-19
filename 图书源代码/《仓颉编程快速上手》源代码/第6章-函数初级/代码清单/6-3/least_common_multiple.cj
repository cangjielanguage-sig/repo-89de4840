/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

func leastCommonMultiple(a: Int64, b: Int64) {
    // 函数参数相当于不可变变量，在函数体内只能读取不能修改
    var m = a
    var n = b

    // 如果m小于n，则交换m和n的值
    if (m < n) {
        var temp = m
        m = n
        n = temp
    }

    // 在m，2m，……，nm之间搜索m和n的最小公倍数
    for (i in m..=n * m : m) {
        if (i % n == 0) {
            println("${a}和${b}的最小公倍数为：${i}")
            break
        }
    }
}

main() {
    // 计算105和30的最小公倍数
    leastCommonMultiple(105, 30)

    // 计算9和45的最小公倍数
    leastCommonMultiple(9, 45)
}
