/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

import std.format.*

func getInterestRate(creditScore: UInt16): ?Float64 {
    match {
        case creditScore < 600 => 0.08  // 相当于Some(0.08)
        case creditScore < 800 => 0.06
        case creditScore < 900 => 0.05
        case creditScore <= 1000 => 0.04
        case _ => None  // 实参错误时返回None
    }
}

main() {
    var interestRate: ?Float64 = getInterestRate(1350)
    // 使用if-let表达式对interestRate进行解构
    if (let Some(ir) <- interestRate) {
        println(ir.format(".2"))
    } else {
        println("信用评分数据错误")
    }
    
    interestRate = getInterestRate(850)
    // 使用getOrThrow函数对interestRate进行解构
    if (interestRate.isSome()) {
        println(interestRate.getOrThrow().format(".2"))
    } else {
        println("信用评分数据错误")
    }
}
