/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */
 
import std.sync.{SyncCounter, sleep}
import std.time.Duration
import std.random.Random
 
main() {    
    let syncCounter = SyncCounter(2)  // 创建一个SyncCounter对象，倒数计数器的初始值为2

    // 创建数据库初始化的线程
    let databaseInitFuture = spawn {
        println("数据库初始化中...")
        sleep(Duration.millisecond * Random().nextInt64(2000))  // 模拟数据库初始化
        println("数据库初始化完成")
        syncCounter.dec()
    }

    // 创建消息队列初始化的线程
    let messageQueueInitFuture = spawn {
        println("消息队列初始化中...")
        sleep(Duration.millisecond * Random().nextInt64(2000))  // 模拟消息队列初始化
        println("消息队列初始化完成")
        syncCounter.dec()
    }

    // 创建部署服务1的线程
    let serviceFuture1 = spawn {
        syncCounter.waitUntilZero()  // 等待数据库和消息队列初始化完成
        println("服务1启动...")
    }

    // 创建部署服务2的线程
    let serviceFuture2 = spawn {
        syncCounter.waitUntilZero()  // 等待数据库和消息队列初始化完成
        println("服务2启动...")
    }

    databaseInitFuture.get()
    messageQueueInitFuture.get()
    serviceFuture1.get()
    serviceFuture2.get()
}
