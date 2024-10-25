/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */
 
import std.socket.{UdpSocket, SocketAddress}

main() {
    try (
        // 创建一个接收端的UdpSocket对象
        receiver = UdpSocket(bindAt: SocketAddress("127.0.0.1", 9999))
    ) {
        receiver.bind()  // 绑定本地端口
        println("接收端 ${receiver.localAddress} 已启动！")
        let buffer = Array<Byte>(1024, item: 0)  // 用于接收发送端数据报的字节数组
        let senderAddress = SocketAddress("127.0.0.1", 8888)  // 指定发送端的Socket地址        
        receiver.connect(senderAddress)  // 只接收指定发送端的数据报
        println("只接收 ${receiver.remoteAddress.getOrThrow()} 的数据报")
        while (true) {
            let len = receiver.receive(buffer)  // 调用receive函数接收数据报
            let datagram = String.fromUtf8(buffer[0..len])
            println("从 ${senderAddress} 接收的数据报为：${datagram}")
            if (datagram == "bye") {
                break
            }
        }
    }
}
