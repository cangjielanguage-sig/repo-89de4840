/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

import std.socket.TcpSocket
 
main() {
    try (
        // 创建一个客户端的TcpSocket对象，要绑定的远程IP地址和端口分别为127.0.0.1和9999
        client = TcpSocket("127.0.0.1", 9999)
    ) {
        // 连接到服务端的TcpServerSocket对象，会自动绑定本地端口
        client.connect()
        println("客户端${client.localAddress} 已启动并连接到服务端${client.remoteAddress}")

        let data = "《图解仓颉编程》"
        println("向 ${client.remoteAddress} 发送的数据为：${data}")
        client.write(data.toArray())  // 将数据发送到服务端
        println("数据发送完毕！")
    }
}
