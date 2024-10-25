/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */
 
import std.socket.{UdpSocket, SocketAddress}
import std.console.Console

main() {
    try (
        // 创建一个发送端的UdpSocket对象
        sender = UdpSocket(bindAt: SocketAddress("127.0.0.1", 8888))
    ) {
        sender.bind()  // 绑定本地端口
        println("发送端 ${sender.localAddress} 已启动！")
        // 指定接收端的Socket地址
        let receiverAddress = SocketAddress("127.0.0.1", 9999)
        sender.connect(receiverAddress)  // 只将数据报发送给指定的接收端
        println("只将数据报发送给 ${sender.remoteAddress.getOrThrow()}")
        while (true) {
            print("请输入：")
            let optDatagram = Console.stdIn.readln()  // 从控制台读取一行字符串
            if (let Some(datagram) <- optDatagram) {  // 读取的是有效的字符串
                sender.send(datagram.toArray())  // 调用send函数发送数据报

                if (datagram == "bye") {
                    println("发送端已关闭！")
                    break
                }
            } else {
                println("输入无效！")
            }
        }
    }
}
