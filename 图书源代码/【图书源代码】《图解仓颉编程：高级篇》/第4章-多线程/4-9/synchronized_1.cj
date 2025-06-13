/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */
 
import std.sync.{ReentrantMutex, sleep}
import std.collection.ArrayList
import std.time.Duration
import std.random.Random

var availableTickets = 10  // 定义一个全局变量来存储待售的车票数
let reentrantMutex = ReentrantMutex()  // 创建一个可重入互斥锁

// 售票
func sellTickets() {
    // 售票窗口在一直卖票
    while (true) {
        synchronized(reentrantMutex) {  // 自动获取锁和释放锁
            if (availableTickets <= 0) {  // 判断是否还有票可以售卖
                break  // 退出while循环然后函数结束执行，或者使用return直接结束函数执行
            }
            availableTickets--  // 剩余车票数减1

            var info = "窗口${Thread.currentThread.id}售出1张车票"
            info += "\t剩余车票数：${availableTickets}"
            println(info)  // 输出提示信息
        }
        sleep(Duration.millisecond * Random().nextInt64(3000))  // 模拟一些处理时间
    }
}

main() {
    // 创建一个ArrayList来存储所有子线程对应的Future实例
    let futureArrayList = ArrayList<Future<Unit>>()

    // 创建3个子线程，模拟3个售票窗口
    for (_ in 0..3) {
        let future = spawn {
            sellTickets()  // 售票
        }

        // 将子线程对应的Future实例添加到futureArrayList中
        futureArrayList.append(future)
    }

    // 等待所有子线程执行结束
    for (future in futureArrayList) {
        future.get()  // 阻塞主线程，直到future对应的子线程执行结束
    }
}
