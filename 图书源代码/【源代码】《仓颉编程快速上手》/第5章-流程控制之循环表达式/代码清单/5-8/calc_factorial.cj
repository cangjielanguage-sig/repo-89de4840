/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

main() {
    var factorial = 1

    // 使用for-in表达式计算阶乘
    for (number in 1..=10) {
        factorial *= number
        println("${number}! : ${factorial}")
    }
}
