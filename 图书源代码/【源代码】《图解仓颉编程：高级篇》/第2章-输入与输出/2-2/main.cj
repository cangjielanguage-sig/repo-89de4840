/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

import std.fs.*

// 重命名指定目录dirPath中扩展名为extension的文件，为文件名加上指定后缀suffix
func renameFileNames(dirPath: Path, extension: String, suffix: String) {
    try {
        let dir = Directory(dirPath)
        let fileInfos = dir.fileList()  // 获取文件列表

        for (fileInfo in fileInfos) {
            if (let Some(extensionName) <- fileInfo.path.extensionName) {
                if (extensionName == extension) {
                    // 将文件路径分割为目录路径和文件名
                    let (optDirPath, optFileName) = fileInfo.path.split()
                    // 获得目录路径
                    let dirPath = optDirPath.getOrThrow()

                    // 为文件名加上指定后缀
                    var fileName = optFileName.getOrThrow().trimRight("." + extension)
                    fileName += suffix + "." + extension

                    // 获得重命名之后的文件路径
                    let destPath = dirPath.join(fileName)

                    // 调用move函数对文件进行重命名
                    File.move(fileInfo.path, destPath, false)
                }
            }
        }
    } catch (e: FSException) {
        e.printStackTrace()
    }
}

main() {
    // 调用函数renameFileNames将项目文件夹下的src/test_dir中的所有cj文件重命名
    renameFileNames(Path("./src/test_dir"), "cj", "_九丘教育")
}
