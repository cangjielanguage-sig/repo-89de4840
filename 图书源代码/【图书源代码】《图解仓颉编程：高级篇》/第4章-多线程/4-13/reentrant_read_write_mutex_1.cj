/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */
 
import std.sync.*
import std.collection.ArrayList
import std.time.Duration
import std.random.Random

main() {
    let readWriteMutex = ReentrantReadWriteMutex()  // 创建一个可重入读写锁
    let readMtx = readWriteMutex.readMutex  // 读锁
    let writeMtx = readWriteMutex.writeMutex  // 写锁

    let futureArrayList = ArrayList<Future<Unit>>()  // 存储所有线程

    // 创建一个写线程
    let writeFuture1 = spawn {
        synchronized(writeMtx) {
            println("线程${Thread.currentThread.id} 持有了写锁")
            sleep(Duration.second * 3)  // 持续持有写锁
            println("线程${Thread.currentThread.id} 释放了写锁")
        }
    }
    futureArrayList.append(writeFuture1)

    // 再创建一个写线程
    let writeFuture2 = spawn {
        sleep(Duration.second)  // 保证writeFuture1一定可以获得写锁

        synchronized(writeMtx) {
            println("线程${Thread.currentThread.id} 持有了写锁")

            // 模拟持有随机时间段（2000 ~ 5000毫秒）的写锁
            sleep(Duration.millisecond * (Random().nextInt64(3000) + 2000))

            println("线程${Thread.currentThread.id} 释放了写锁")
        }
    }
    futureArrayList.append(writeFuture2)

    // 创建3个读线程
    for (_ in 0..3) {
        let readFuture = spawn {
            sleep(Duration.second)  // 保证writeFuture1一定可以获得写锁

            synchronized(readMtx) {
                println("线程${Thread.currentThread.id} 持有了读锁")

                // 模拟持有随机时间段（2000 ~ 5000毫秒）的读锁
                sleep(Duration.millisecond * (Random().nextInt64(3000) + 2000))

                println("线程${Thread.currentThread.id} 释放了读锁")
            }
        }
        futureArrayList.append(readFuture)
    }

    // 等待所有线程执行结束
    for (future in futureArrayList) {
        future.get()
    }
}
