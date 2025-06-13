/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

import std.socket.TcpServerSocket

main() {
    try (
        // 创建一个服务端的TcpServerSocket对象，要绑定的本地端口为9999
        server = TcpServerSocket(bindAt: 9999)) {
        server.bind() // 绑定本地端口
        println("服务端已启动！")

        // 阻塞式等待接受客户端的连接，返回一个TcpSocket对象
        try (client = server.accept()) {
            println("服务端${client.localAddress} 已连接客户端${client.remoteAddress}")

            let data = "《图解仓颉编程》 一图胜千言"
            println("向 ${client.remoteAddress} 发送的数据为：${data}")
            client.write(data.toArray()) // 将数据发送到服务端
            println("数据发送完毕！")
        }
    }
}
