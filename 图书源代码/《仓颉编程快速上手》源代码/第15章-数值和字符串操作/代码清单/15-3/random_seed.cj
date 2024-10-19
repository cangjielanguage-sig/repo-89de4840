/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

import std.random.Random
import std.collection.ArrayList

main() {
    let rnd = Random(30)  // 创建Random对象，种子大小为30
    let randomNumbers = ArrayList<Int8>()  // 用于存储随机数的动态数组

    // 生成10个Int8类型的随机整数，存入randomNumbers
    for (_ in 0..10) {
        randomNumbers.append(rnd.nextInt8())
    }
    println(randomNumbers)
}
