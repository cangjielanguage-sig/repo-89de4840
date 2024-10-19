/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

func calcFactorial(number: UInt64) {
    var factorial: UInt64 = 1
    for (i in 1..=number) {
        factorial *= i
    }
    return factorial
}

main() {
    // 调用函数calcFactorial计算10的阶乘
    println("10的阶乘为：${calcFactorial(10)}")

    // 调用函数calcFactorial计算15的阶乘
    println("15的阶乘为：${calcFactorial(15)}")
}
