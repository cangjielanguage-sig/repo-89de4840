/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */
 
import std.socket.{UdpSocket, SocketAddress}

main() {
    try (
        // 创建一个发送端的UdpSocket对象，要绑定的本地IP地址和本地端口分别为127.0.0.1和8888
        sender = UdpSocket(bindAt: SocketAddress("127.0.0.1", 8888))
    ) {
        sender.bind()  // 绑定本地端口
        println("发送端 ${sender.localAddress} 已启动！")
        // 指定接收端的Socket地址
        let receiverAddress = SocketAddress("127.0.0.1", 9999)
        let datagram = "《图解仓颉编程》 一图胜千言"
        println("向 ${receiverAddress} 发送的数据报为：${datagram}")
        sender.sendTo(receiverAddress, datagram.toArray())  // 将数据报发送给接收端
        println("数据报发送完毕！")
    }
}
