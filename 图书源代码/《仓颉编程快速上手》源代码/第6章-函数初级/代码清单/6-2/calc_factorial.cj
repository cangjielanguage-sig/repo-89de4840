/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

func calcFactorial(number: Int64) {
    var factorial: Int64 = 1
    for (i in 1..=number) {
        factorial *= i
    }
    println("${number}! : ${factorial}")
}

main() {
    // 调用函数calcFactorial计算10的阶乘
    calcFactorial(10)

    // 调用函数calcFactorial计算15的阶乘
    calcFactorial(15)
}
