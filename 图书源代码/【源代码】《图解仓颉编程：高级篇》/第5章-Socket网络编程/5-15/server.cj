/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

import std.socket.{TcpServerSocket, TcpSocket}
import std.collection.ArrayList

let onlineClients = ArrayList<TcpSocket>()  // 用于存储所有在线客户端的TcpSocket对象

// 接收消息，并将该消息转发给所有在线的客户端
func receiveForwardMessage(client: TcpSocket) {
    let socketAddress = client.remoteAddress.toString()  // 客户端的IP地址和端口
    let messageHead = socketAddress.toString() + "#"  // 消息头

    let onlineMessage = messageHead + "上线了！"
    sendToAllOnline(onlineMessage.toArray())  // 将上线的消息发送给所有在线的客户端

    let buffer = Array<Byte>(1024, item: 0)  // 用于接收客户端发送消息的字节数组
    var len: Int64  // 每次从客户端读取的字节数
    while (true) {
        len = client.read(buffer)  // 阻塞式等待并读取客户端发送的消息
        if (len == 0) {
            // 从onlineClients中移除client
            onlineClients.removeIf {socket: TcpSocket => socket == client}
            client.close()  // 关闭client
            let offlineMessage = messageHead + "下线了！"
            sendToAllOnline(offlineMessage.toArray())  // 将下线的消息发送给所有在线的客户端
            break
        }
        let messageToSend = messageHead + String.fromUtf8(buffer[0..len])
        sendToAllOnline(messageToSend.toArray())  // 将接收的消息转发给所有在线的客户端
    }
}

// 将消息发送给所有在线的客户端
func sendToAllOnline(buffer: Array<Byte>) {
    // 遍历所有在线的客户端
    for (clinetSocket in onlineClients) {
        clinetSocket.write(buffer)  // 将消息发送给在线的客户端
    }
}

main() {
    try (
        // 创建一个服务端的TcpServerSocket对象，要绑定的本地端口为9999
        server = TcpServerSocket(bindAt: 9999)
    ) {
        server.bind()  // 绑定本地端口
        println("服务端已启动！")

        while (true) {  // 与多个客户端连接
            // 阻塞式等待接受客户端的连接，返回一个TcpSocket对象
            let client = server.accept()
            onlineClients.append(client)  // 将该客户端添加到onlineClients中
            // 创建一个子线程
            spawn {
                receiveForwardMessage(client)
            }
        }
    }
}
