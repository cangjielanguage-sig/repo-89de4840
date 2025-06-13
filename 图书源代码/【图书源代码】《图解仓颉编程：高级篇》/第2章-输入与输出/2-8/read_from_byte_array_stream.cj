/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

import std.io.{ByteArrayStream, SeekPosition}

main() {
    let cache1 = ByteArrayStream()
    cache1.write("0123456789".toArray())

    let byteArray = Array<Byte>(5, item: 0)

    // 调用read函数从cache1中读取字节数据到byteArray中
    cache1.read(byteArray)
    println("read函数读取的数据：${String.fromUtf8(byteArray)}")

    // 调用copyTo函数将cache1中还没读取的数据拷贝到cache2中
    let cache2 = ByteArrayStream()
    cache1.copyTo(cache2)
    println("调用copyTo函数之后cache1的position：${cache1.position}")
    println("\ncache2中的数据量：${cache2.length}")
    println("cache2中的数据：${String.fromUtf8(cache2.bytes())}")

    // 调用clone函数创建cache1的副本cache3
    cache1.seek(Begin(3))  // 将cache1的position修改为3
    let cache3 = cache1.clone()
    println("\ncache3中还没读取的数据：${String.fromUtf8(cache3.bytes())}")
    println("cache3的position：${cache3.position}")

    // 查看cache3中的所有数据
    cache3.seek(Begin(0))
    println("cache3中的所有数据：${String.fromUtf8(cache3.bytes())}")

    // 调用readToEnd函数读取cache1中还没读取的数据
    println("\ncache1中还没读取的数据：${String.fromUtf8(cache1.readToEnd())}")
    println("调用readToEnd函数之后cache1的position：${cache1.position}")
}
