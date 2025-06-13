/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

import std.sync.AtomicInt64
import std.collection.ArrayList

// 创建一个AtomicInt64类型的实例，其中包装了页面点击次数
let clickCount = AtomicInt64(6800)

main() {
    // 创建一个ArrayList来存储所有子线程对应的Future实例
    let futureArrayList = ArrayList<Future<Int64>>()

    // 创建2000个子线程
    for (_ in 0..2000) {
        let future = spawn {
            clickCount.fetchAdd(1)  // 在每个子线程中增加点击次数，这是一个原子操作
        }

        // 将子线程对应的Future实例添加到futureArrayList中
        futureArrayList.append(future)
    }

    // 等待所有子线程执行结束
    for (future in futureArrayList) {
        future.get()  // 阻塞主线程，直到future对应的子线程执行结束
    }

    println("最终点击次数：${clickCount.load()}")  // 输出最终点击次数
}
