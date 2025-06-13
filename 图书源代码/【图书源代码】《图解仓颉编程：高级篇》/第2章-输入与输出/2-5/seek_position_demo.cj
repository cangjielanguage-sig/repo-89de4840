/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

import std.fs.{File, OpenOption}
import std.io.SeekPosition

main() {
    try (
        // 以只读模式打开文件
        file = File("./src/test_dir/test.txt", Open(true, false))
    ) {
        // 文件刚被打开时的length、position和remainLength
        println("刚打开时：")
        println("\tlength：${file.length}")
        println("\tposition：${file.position}")
        println("\tremainLength：${file.remainLength}")

        // 调用read函数读取6个字节
        let byteArray = Array<Byte>(6, item: 0)  // 创建一个容量为6的字节数组
        println("\n已读取字节数：${file.read(byteArray)}")
        println("读取的文本：${String.fromUtf8(byteArray)}")

        // 读取6个字节之后的position和remainLength
        println("\n读取6个字节之后：")
        println("\tposition：${file.position}")
        println("\tremainLength：${file.remainLength}")

        // 调用seek函数将光标位置从当前位置后移6个字节
        println("\n调用seek后文件头到跳转后位置的偏移量：${file.seek(Current(6))}")

        // 后移6个字节之后的position和remainLength
        println("\n后移6个字节之后：")
        println("\tposition：${file.position}")
        println("\tremainLength：${file.remainLength}")

        // 调用readToEnd函数读取剩余数据
        println("\n最后读取的文本：${String.fromUtf8(file.readToEnd())}")
    }
}
