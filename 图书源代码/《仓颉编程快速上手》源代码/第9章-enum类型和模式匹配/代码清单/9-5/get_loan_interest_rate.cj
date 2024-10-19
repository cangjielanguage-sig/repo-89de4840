/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

import std.format.*

func getInterestRate(creditScore: UInt16) {
    match {
        case creditScore < 600 => 0.08
        case creditScore < 800 => 0.06
        case creditScore < 900 => 0.05
        case creditScore <= 1000 => 0.04
        case _ => 0.0  // 使用通配符表示true
    }
}

main() {
    var interestRate = getInterestRate(350)
    println(interestRate.format(".2"))

    interestRate = getInterestRate(850)
    println(interestRate.format(".2"))
}
