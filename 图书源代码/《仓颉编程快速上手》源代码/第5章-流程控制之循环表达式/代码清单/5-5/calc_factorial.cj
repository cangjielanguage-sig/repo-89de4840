/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

main() {
    var number = 0
    var factorial = 1

    while (number < 10) {
        number++
        factorial *= number
        println("${number}! : ${factorial}")
    }
}
