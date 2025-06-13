/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

import std.format.*

main() {
    println(2 ** 3)  // 输出：8
    println((1.21 ** 0.5).format(".2"))  // 输出：1.10
    println(3 / 2)   // 输出：1
    println(5 / 2)   // 输出：2
    println((3.0 / 2.0).format(".2"))  // 输出：1.50
    println((5.0 / 2.0).format(".2"))  // 输出：2.50
    println(3 % 2)    // 输出：1
    println(13 % 5)  // 输出：3
    println(3 * -7)   // 输出：-21
    println(120 / 5 % 3 * 7)        // 输出：0
    println(120 / 5 % (3 * 7))     // 输出：3
    println(120 / (5 % 3) * 7)     // 输出：420
    println(120 / (5 % (3 * 7)))  // 输出：24
}
