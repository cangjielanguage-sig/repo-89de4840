/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

import std.socket.TcpServerSocket
import std.fs.{Path, File}
 
main() {
    try (
        // 创建一个服务端的TcpServerSocket对象，要绑定的本地端口为9999
        server = TcpServerSocket(bindAt: 9999)
    ) {
        server.bind()  // 绑定本地端口
        println("服务端已启动！")

        try (
            // 等待客户端连接，返回TcpSocket对象
            client = server.accept(),
            // 以只写模式创建从客户端读取的文件
            file = File.create(Path("./src/test2.txt"))
        ) {
            let buffer = Array<Byte>(1024, item: 0)  // 用于接收客户端数据的字节数组
            var len: Int64  // 每次从客户端读取并写入到文件的字节数
            while (true) {  // 只要数据没有全部读取完毕，就循环读取
                len = client.read(buffer)  // 阻塞式等待读取客户端发送的数据
                if (len == 0) {
                    break  // 数据全部读取完毕，退出循环
                }
                file.write(buffer[0..len])  // 将读取的所有字节写入到文件
            }
            println("读取完毕！")
        }
    }
}
