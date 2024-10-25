/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

import std.socket.TcpSocket

main() {
    try (
        // 创建一个客户端的TcpSocket对象，要绑定的远程IP地址和端口分别为127.0.0.1和9999
        client = TcpSocket("127.0.0.1", 9999)) {
        // 连接到服务端的TcpServerSocket对象，会自动绑定本地端口
        client.connect()
        println("客户端${client.localAddress} 已启动并连接到服务端${client.remoteAddress}")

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
