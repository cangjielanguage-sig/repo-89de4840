/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */
 
import std.time.*

import my_macros.MeasureTime

@MeasureTime
func calcSum(a: Int64, b: Int64): Int64 {
    var sum = 0
    for (i in a..=b) {
        sum += i
    }
    sum
}

main() {
    println("calcSum(1, 100): ${calcSum(1, 100)}\n")
    println("calcSum(10000, 100000): ${calcSum(10000, 100000)}")
}
