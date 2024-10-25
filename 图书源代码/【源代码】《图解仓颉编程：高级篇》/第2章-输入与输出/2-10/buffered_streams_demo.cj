/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

import std.io.{BufferedInputStream, BufferedOutputStream}
import std.fs.{File, OpenOption}

main() {
    try (
        // 源文件和对应的缓冲输入流
        srcFile = File.openRead("./src/test_dir/src_file.txt"),
        bufInStream = BufferedInputStream(srcFile),

        // 目标文件和对应的缓冲输出流
        destFile = File("./src/test_dir/dest_file.txt", CreateOrTruncate(false)),
        bufOutStream = BufferedOutputStream(destFile)
    ) {
        let byteArray = Array<Byte>(10, item: 0)  // 临时存储数据的字节数组
        var len: Int64  // 每次读取的字节数

        // 通过缓冲流从srcFile中不断读取数据写入destFile
        while (true) {
            // 通过bufInStream从srcFile中读取数据到byteArray中
            len = bufInStream.read(byteArray)

            // 如果数据全部读取完毕，退出循环
            if (len == 0) {
                break
            }

            // 通过bufOutStream将读取的数据写入destFile
            bufOutStream.write(byteArray.slice(0, len))
        }
    }
}
