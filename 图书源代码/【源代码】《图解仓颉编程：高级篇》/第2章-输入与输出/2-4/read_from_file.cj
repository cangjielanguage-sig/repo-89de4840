/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

import std.fs.{Path, File, FSException}

main() {
    let path = Path("./src/test_dir/test.txt")

    try {
        // 读取文件中的数据
        let byteArray = File.readFrom(path)

        // 输出解码之后的文本内容
        println(String.fromUtf8(byteArray))
    } catch (e: FSException) {
        e.printStackTrace()
    }
}
