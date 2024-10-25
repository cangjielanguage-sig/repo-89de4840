/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

import std.sync.{AtomicBool, sleep}
import std.time.Duration
import std.random.Random
import std.collection.ArrayList

// 创建一个AtomicBool类型的实例，用于标记打印机是否正在打印，初始时不在打印
let isPrinting = AtomicBool(false)

func printControl() {
    // 如果打印机正在打印，则输出等待的信息
    if (isPrinting.load()) {
        println("线程${Thread.currentThread.id} 正在等待打印")
    }

    // 当前线程在打印机空闲时开始打印
    while (true) {
        // 在成功设置打印标志为true后开始打印
        if (isPrinting.compareAndSwap(false, true)) {
            println("线程${Thread.currentThread.id} 正在打印...")
            sleep(Duration.millisecond * Random().nextInt64(3000))  // 模拟打印时间
            println("线程${Thread.currentThread.id} 打印完毕")
            isPrinting.store(false)  // 设置打印标志为false
            break
        }
    }
}

main() {
    // 创建一个ArrayList来存储所有子线程对应的Future实例
    let futureArrayList = ArrayList<Future<Unit>>()

    // 创建5个打印子线程
    for (_ in 0..5) {
        let future = spawn {
            printControl()
        }

        // 将子线程对应的Future实例添加到futureArrayList中
        futureArrayList.append(future)
    }

    // 等待所有子线程执行结束
    for (future in futureArrayList) {
        future.get()  // 阻塞主线程，直到future对应的子线程执行结束
    }
    println("所有线程打印完毕")
}
