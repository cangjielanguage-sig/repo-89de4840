/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

import std.io.BufferedInputStream
import std.fs.File

main() {
    try (
        // 以只读模式打开test.txt
        file = File.openRead("./src/test_dir/test.txt"),

        // 创建一个内部缓冲区容量为4的BufferedInputStream实例，绑定输入流file
        bufInStream = BufferedInputStream(file, 4)
    ) {
        // 创建一个容量为3的字节数组，用于存储读取的数据
        let byteArray = Array<Byte>(3, item: 0)

        // 通过bufInStream从file中读取数据
        // 第1次读取
        bufInStream.read(byteArray)
        println("第1次读取：")
        println("\t读取的数据：${String.fromUtf8(byteArray)}")
        println("\tfile的position：${file.position}")

        // 第2次读取
        bufInStream.read(byteArray)
        println("\n第2次读取：")
        println("\t读取的数据：${String.fromUtf8(byteArray)}")
        println("\tfile的position：${file.position}")

        // 第3次读取
        bufInStream.read(byteArray)
        println("\n第3次读取：")
        println("\t读取的数据：${String.fromUtf8(byteArray)}")
        println("\tfile的position：${file.position}")

        // 第4次读取
        bufInStream.read(byteArray)
        println("\n第4次读取：")
        println("\t读取的数据：${String.fromUtf8(byteArray)}")
        println("\tfile的position：${file.position}")

        // 第5次读取
        bufInStream.read(byteArray)
        println("\n第5次读取：")
        println("\t此时的byteArray：${String.fromUtf8(byteArray)}")
        println("\tfile的position：${file.position}")
    }
}
