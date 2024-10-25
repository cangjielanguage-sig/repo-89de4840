/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

import std.socket.TcpSocket
import std.fs.{Path, File}

main() {
    try (
        // 创建一个客户端的TcpSocket对象
        client = TcpSocket("127.0.0.1", 9999),
        // 以只读模式打开文件
        file = File.openRead(Path("./src/test1.txt"))
    ) {
        client.connect()  // 连接到服务端的TcpServerSocket对象，会自动绑定本地端口
        let buffer = Array<Byte>(1024, item: 0)  // 用于存储要发送的数据的字节数组
        var len: Int64  // 每次从文件中读取并发送到服务端的字节数
        while (true) {  // 只要数据没有全部读取完毕，就循环读取
            len = file.read(buffer)  // 将文件中的数据读取到字节数组
            if (len == 0) {
                break  // 数据全部读取完毕，退出循环
            }
            client.write(buffer[0..len])  // 将读取的所有字节发送到服务端
        }
        println("写入完毕！")
    }
}
