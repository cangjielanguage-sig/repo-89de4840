/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

import std.socket.TcpServerSocket

main() {
    try (
        // 创建一个服务端的TcpServerSocket对象，要绑定的本地端口为9999
        server = TcpServerSocket(bindAt: 9999)
    ) {
        server.bind()  // 绑定本地端口
        println("服务端已启动！")

        // 阻塞式等待接受客户端的连接，返回一个TcpSocket对象
        try (client = server.accept()) {
            println("服务端${client.localAddress} 已连接客户端${client.remoteAddress}")

            let buffer = Array<Byte>(1024, item: 0)  // 用于接收客户端发送数据的字节数组
            var len: Int64  // 每次从客户端读取的字节数
            while (true) {  // 只要数据没有全部读取完毕，就循环读取
                len = client.read(buffer)  // 阻塞式等待读取客户端发送的数据
                if (len == 0) {
                    break  // 数据全部读取完毕，退出循环
                }
                let data = String.fromUtf8(buffer[0..len])
                println("从 ${client.remoteAddress} 读取的数据为：${data}")
            }
        }
    }
}
