/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

import std.math.*
import std.format.Formatter

main() {
    // 向上取整
    println(ceil(10.1).format(".2"))   // 输出：11.00
    println(ceil(10.5).format(".2"))   // 输出：11.00
    println(ceil(10.9).format(".2"))   // 输出：11.00
    println(ceil(-10.3).format(".2"))  // 输出：-10.00

    // 向下取整
    println(floor(10.1).format(".2"))   // 输出：10.00
    println(floor(10.5).format(".2"))   // 输出：10.00
    println(floor(10.9).format(".2"))   // 输出：10.00
    println(floor(-10.3).format(".2"))  // 输出：-11.00

    // 截断
    println(trunc(10.1).format(".2"))   // 输出：10.00
    println(trunc(10.5).format(".2"))   // 输出：10.00
    println(trunc(10.9).format(".2"))   // 输出：10.00
    println(trunc(-10.3).format(".2"))  // 输出：-10.00

    // 舍入
    println(round(10.1).format(".2"))   // 输出：10.00
    println(round(10.5).format(".2"))   // 输出：10.00
    println(round(10.9).format(".2"))   // 输出：11.00
    println(round(-10.3).format(".2"))  // 输出：-10.00
    println(round(9.5).format(".2"))    // 输出：10.00
}
