/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

main() {
    var sum = 0

    // 使用for-in表达式计算累加的和
    for (number in 1..=10) {
        sum += number
    }

    println(sum)
}
