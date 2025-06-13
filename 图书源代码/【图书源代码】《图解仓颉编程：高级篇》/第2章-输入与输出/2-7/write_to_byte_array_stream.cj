/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

import std.io.{ByteArrayStream, SeekPosition}

main() {
    let cache = ByteArrayStream()  // 创建一个空的ByteArrayStream对象cache

    // cache刚创建时的相关属性
    println("刚创建时：")
    println("\tlength：${cache.length}")
    println("\tremainLength：${cache.remainLength}")
    println("\tposition：${cache.position}")

    // 调用write函数向cache中写入字节数组
    cache.write("01234".toArray())

    // 写入"01234"之后cache的相关属性
    println("\n写入\"01234\"之后：")
    println("\tlength：${cache.length}")
    println("\tremainLength：${cache.remainLength}")
    println("\tposition：${cache.position}")  // 调用write函数写入时不影响position值

    // 调用seek函数调整当前光标位置
    cache.seek(Begin(3))
    // 再次调用write函数向cache中写入字节数组
    cache.write("56789".toArray())

    // 写入"56789"之后cache的相关属性
    println("\n写入\"56789\"之后：")
    println("\tlength：${cache.length}")
    println("\tremainLength：${cache.remainLength}")
    println("\tposition：${cache.position}")

    // 调用bytes函数查看cache中还没读取的数据
    println("\ncache中还没读取的数据：${String.fromUtf8(cache.bytes())}")

    // 查看cache中的所有数据
    cache.seek(Begin(0))
    println("\ncache中的所有数据：${String.fromUtf8(cache.bytes())}")
}
