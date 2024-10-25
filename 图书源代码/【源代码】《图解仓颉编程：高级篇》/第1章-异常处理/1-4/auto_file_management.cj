/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

import std.fs.{File, FSException}

main() {
    try (file = File.openRead(#".\src\test_file.txt"#)) {
        // 操作文件对象
        println("文件大小：${file.length}")
        println("文件名：${file.info.path.fileNameWithoutExtension.getOrThrow()}")
        println("文件扩展名：${file.info.path.extensionName.getOrThrow()}")
    } catch (e: FSException | NoneValueException) {
        e.printStackTrace()
    }
}
