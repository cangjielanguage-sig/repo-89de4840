/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

func summation(n: UInt64) {
    var sum: UInt64 = 0
    for (i in 1..=n) {
        sum += i
    }
    println(sum)
}

main() {
    summation(10)
}
