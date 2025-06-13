/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */
 
import std.socket.{UdpSocket, SocketAddress}

main() {
    try (
        // 创建一个接收端的UdpSocket对象，要绑定的本地IP地址和本地端口分别为127.0.0.1和9999
        receiver = UdpSocket(bindAt: SocketAddress("127.0.0.1", 9999))
    ) {
        receiver.bind()  // 绑定本地端口
        println("接收端 ${receiver.localAddress} 已启动！")

        let buffer = Array<Byte>(1024, item: 0)  // 用于接收发送端数据报的字节数组
        while (true) {
            // 阻塞式等待接收发送端的数据报
            let (senderAddress, len) = receiver.receiveFrom(buffer)
            let datagram = String.fromUtf8(buffer[0..len])
            println("从 ${senderAddress} 接收的数据报为：${datagram}")
            if (datagram == "bye") {
                break
            }
        }
    }
}
