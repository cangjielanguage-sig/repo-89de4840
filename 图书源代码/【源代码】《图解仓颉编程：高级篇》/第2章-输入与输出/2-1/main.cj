/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

import std.fs.{Path, Directory, FSException}

// 输出指定目录dirPath中扩展名为extension的文件名
func printTxtFileNames(dirPath: Path, extension: String) {
    try {
        let dir = Directory(dirPath)
        let fileInfos = dir.fileList()  // 获取文件列表

        for (fileInfo in fileInfos) {
            if (let Some(extensionName) <- fileInfo.path.extensionName) {
                if (extensionName == extension) {
                    println(fileInfo.path.fileName.getOrThrow())
                }
            }
        }
    } catch (e: FSException) {
        e.printStackTrace()
    }
}

main() {
    // 调用函数printTxtFileNames输出项目文件夹下的src/test_dir中的所有txt文件的文件名
    printTxtFileNames(Path("./src/test_dir"), "txt")
}
