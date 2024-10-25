/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

import std.fs.*

// 删除指定目录dirPath中的所有子目录和文件
func deleteSubDirectoriesAndFiles(dirPath: Path) {
    try {
        let dir = Directory(dirPath)
        let fileInfos = dir.entryList()  // 获取文件和子目录列表

        for (fileInfo in fileInfos) {
            if (fileInfo.isFile()) {
                // 删除文件
                File.delete(fileInfo.path)
            } else if (fileInfo.isDirectory()) {
                // 删除子目录（包括子目录中的文件及目录）
                Directory.delete(fileInfo.path, recursive: true)
            }
        }
    } catch (e: FSException | IllegalArgumentException) {
        e.printStackTrace()
    }
}

main() {
    // 调用函数deleteSubDirectoriesAndFiles清空项目文件夹下的src/test_dir
    deleteSubDirectoriesAndFiles(Path("./src/test_dir"))
}
