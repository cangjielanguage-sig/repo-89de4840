/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

import std.random.Random

main() {
    let rnd = Random()

    // 生成一个0..10之内Int8类型的随机数
    let rndI8 = rnd.nextInt8(10)
    println(rndI8)

    // 生成一个0..100之内的Int64类型的随机数
    let rndI64 = rnd.nextInt64(100)
    println(rndI64)
}
