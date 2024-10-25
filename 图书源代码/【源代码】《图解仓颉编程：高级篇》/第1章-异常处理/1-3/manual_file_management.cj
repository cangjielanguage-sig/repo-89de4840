/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

import std.fs.{File, FSException}

main() {
    var optFile: ?File = None

    try {
        optFile = File.openRead(#".\src\test_file.txt"#)  // 打开文件

        // 如果成功打开文件，则进行相应的操作
        if (let Some(file) <- optFile) {
            println("文件大小：${file.length}")
            println("文件名：${file.info.path.fileNameWithoutExtension.getOrThrow()}")
            println("文件扩展名：${file.info.path.extensionName.getOrThrow()}")
        }
    } catch (e: FSException | NoneValueException) {
        e.printStackTrace()
    } finally {
        if (let Some(file) <- optFile) {
            try {
                file.close()  // 关闭文件
            } catch (e: FSException) {
                e.printStackTrace()
            }
        }
    }
}
