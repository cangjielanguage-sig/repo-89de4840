/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

import std.random.Random  // 导入Random类

main() {
    let rnd = Random()  // 创建Random对象

    let rndBool = rnd.nextBool()  // 生成一个随机布尔数据
    println(rndBool)

    let rndI8 = rnd.nextInt8()  // 生成一个Int8类型的随机数
    println(rndI8)

    let rndF32 = rnd.nextFloat32()  // 生成一个Float32类型的随机数
    println(rndF32)
}
