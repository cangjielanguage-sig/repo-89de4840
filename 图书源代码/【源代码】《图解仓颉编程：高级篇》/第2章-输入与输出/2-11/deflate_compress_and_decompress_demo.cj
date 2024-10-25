/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

import compress.zlib.{CompressOutputStream, DecompressInputStream}
import std.fs.{File, OpenOption}

main() {
    let srcFilePath = "./src/test_dir/src_file.txt"
    let compressedFilePath = "./src/test_dir/compressed_file.zlib"
    let decompressedFilePath = "./src/test_dir/decompressed_file.txt"

    // 调用函数compressFile对src_file.txt进行压缩
    compressFile(srcFilePath, compressedFilePath)

    // 调用函数decompressFile将compressed_file.zlib解压
    decompressFile(compressedFilePath, decompressedFilePath)

    // 比较src_file.txt和解压的文件decompressed_file.txt是否相同
    println(compareFile(srcFilePath, decompressedFilePath))
}

// 将srcFilePath指定的文件压缩为targetFilePath指定的文件
func compressFile(srcFilePath: String, targetFilePath: String) {
    try (
        // 以只读模式打开srcFile
        srcFile = File.openRead(srcFilePath),

        // 以只写模式打开targetFile
        targetFile = File(targetFilePath, CreateOrTruncate(false)),
        // 创建CompressOutputStream实例，绑定targetFile
        compOutStream = CompressOutputStream(targetFile)
    ) {
        let byteArray = Array<Byte>(1024, item: 0)  // 临时存储数据的字节数组
        var len: Int64  // 每次读取的字节数

        while (true) {
            len = srcFile.read(byteArray)  // 从srcFile中读取数据到byteArray
            
            // 全部读取完毕之后退出循环
            if (len == 0) {
                break
            }

            // 通过compOutStream压缩读取的数据并写入targetFile
            compOutStream.write(byteArray.slice(0, len))
        }
    }
    println("文件压缩完成！")
}

// 将srcFilePath指定的文件解压为targetFilePath指定的文件
func decompressFile(srcFilePath: String, targetFilePath: String) {
    try (
        // 以只读模式打开srcFile
        srcFile = File.openRead(srcFilePath),
        // 创建DecompressInputStream实例，绑定srcFile
        decompInStream = DecompressInputStream(srcFile),

        // 以只写模式打开targetFile
        targetFile = File(targetFilePath, CreateOrTruncate(false))
    ) {
        let byteArray = Array<Byte>(1024, item: 0)  // 临时存储数据的字节数组
        var len: Int64  // 每次读取的字节数

        while (true) {
            len = decompInStream.read(byteArray) // 从srcFile中读取并解压数据到byteArray

            // 全部数据处理完毕之后退出循环
            if (len == 0) {
                break
            }

            // 将解压的数据写入targetFile
            targetFile.write(byteArray.slice(0, len))
        }
    }    
    println("文件解压完成！")
}

// 比较filePath1和filePath2指定的文件内容是否相同
func compareFile(filePath1: String, filePath2: String) {
    File.readFrom(filePath1) == File.readFrom(filePath2)
}
