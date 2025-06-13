/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

import std.fs.{Path, File, OpenOption}
import std.io.SeekPosition

main() {
    let destPath = Path("./src/test_dir/test.txt")
    let srcPath = Path("./src/test_dir/temp.txt")

    // 调用writeTo函数向temp.txt中写入数据
    var byteArray = "一图胜千言".toArray()
    File.writeTo(srcPath, byteArray, openOption: CreateOrTruncate(false))

    try (
        // 打开test.txt，将openOption指定为Append
        destFile = File(destPath, Append),
        // 以只读模式打开temp.txt
        srcFile = File(srcPath, Open(true, false))
    ) {
        // 调用write函数向test.txt的末尾写入一个换行符
        byteArray = "\n".toArray()
        destFile.write(byteArray)

        // 调用copyTo函数将temp.txt中的文本写入test.txt末尾
        srcFile.seek(Begin(0))  // 确保srcFile的当前光标位置在文件头
        srcFile.copyTo(destFile)
    }
}
