/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */
 
import std.socket.{UdpSocket, SocketAddress}
import std.console.Console
import std.convert.Parsable

// 接收消息
func receiveMessage(receiver: UdpSocket) {
    let buffer = Array<Byte>(1024, item: 0)  // 用于接收发送端数据报的字节数组
    while (true) {
        let (senderAddress, len) = receiver.receiveFrom(buffer)
        let datagram = String.fromUtf8(buffer[0..len])
        println("${senderAddress} 说：${datagram}")
        if (datagram == "bye") {
            println("${senderAddress} 下线了！")
            break
        }
    }
}

// 发送消息
func sendMessage(sender: UdpSocket, receiverAddress: SocketAddress) {
    while (true) {
        let optDatagram = Console.stdIn.readln()  // 从控制台读取一行字符串
        if (let Some(datagram) <- optDatagram) {  // 读取的是有效的字符串
            // 将数据报发送给接收端
            sender.sendTo(receiverAddress, datagram.toArray())
            if (datagram == "bye") {
                println("发送端已关闭！")
                break
            }
        } else {
            println("输入无效！")
        }
    }
}

main() {
    print("请输入本地端口：")
    let localPort = UInt16.parse(Console.stdIn.readln().getOrThrow())
    print("请输入远程IP地址：")
    let remoteIP = Console.stdIn.readln().getOrThrow()
    print("请输入远程端口：")
    let remotePort = UInt16.parse(Console.stdIn.readln().getOrThrow())
    let receiverAddress = SocketAddress(remoteIP, remotePort)  // 接收端的Socket地址

    try (
        udpSocket = UdpSocket(bindAt: SocketAddress("127.0.0.1", localPort))
    ) {
        udpSocket.bind()  // 绑定本地端口
        println("${udpSocket.localAddress} 已上线")

        // 创建用于接收消息的子线程
        let receiverFuture = spawn {
            receiveMessage(udpSocket)
        }

        // 创建用于发送消息的子线程
        let senderFuture = spawn {
            sendMessage(udpSocket, receiverAddress)
        }

        // 阻塞主线程，直到子线程结束
        senderFuture.get()
        receiverFuture.get()
    }
}
