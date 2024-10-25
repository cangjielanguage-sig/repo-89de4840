/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

import std.socket.{TcpSocket, SocketException}
import std.console.Console
import std.convert.Parsable

// 向服务端发送消息
func sendMessage(client: TcpSocket) {
    while (true) {
        let optMessage = Console.stdIn.readln()  // 从控制台读取一行字符串
        if (let Some(message) <- optMessage) {  // 如果读取的是有效的字符串
            if (message == "bye") {
                client.close()  // 关闭client
                break
            }
            client.write(message.toArray())  // 将消息发送给服务端
        } else {
            println("输入无效！")
        }
    }
}

// 接收服务端转发的消息
func receiveMessage(client: TcpSocket) {
    let buffer = Array<Byte>(1024, item: 0)  // 用于接收服务端转发消息的字节数组
    while (true) {
        try {
            let len = client.read(buffer)  // 阻塞式等待接收服务端转发的消息
            let message = String.fromUtf8(buffer[0..len])  // 服务端转发的消息
            let array = message.split("#", 2)  // 根据分割符"#"将消息分割为两部分
            let socketAddress = array[0]  // 得到IP地址和端口
            let messageBody = array[1]  // 得到消息的正文
            if (socketAddress == client.localAddress.toString()) {
                // 输出消息的正文
                println("我：${messageBody}")
            } else {
                // 输出消息中的Socket地址和消息的正文
                println("${socketAddress}：${messageBody}")
            }
        } catch (e: SocketException) {
            println("我已下线")
            break
        }
    }
}

main() {
    // 创建一个客户端的TcpSocket对象，要绑定的远程IP地址和端口分别为127.0.0.1和9999
    let client = TcpSocket("127.0.0.1", 9999)

    client.connect()  // 连接到服务端的TcpServerSocket对象，会自动绑定本地端口
    println("客户端 ${client.localAddress} 已启动！")

    // 创建一个发送消息的子线程
    let sendMessageFuture = spawn {
        sendMessage(client)  // 向服务端发送消息
    }

    // 创建一个接收消息的子线程
    let receiveMessageFuture = spawn {
        receiveMessage(client)  // 接收服务端转发的消息
    }

    sendMessageFuture.get()  // 阻塞主线程，直到发送消息的子线程执行结束
    receiveMessageFuture.get()  // 阻塞主线程，直到接收消息的子线程执行结束
}
