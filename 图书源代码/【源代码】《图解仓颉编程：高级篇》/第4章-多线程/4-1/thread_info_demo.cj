/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */
 
import std.collection.ArrayList

main() {
    // 创建一个ArrayList来存储所有子线程对应的Future实例
    let futureArrayList = ArrayList<Future<Unit>>()

    // 创建3个子线程
    for (_ in 0..3) {
        let future = spawn {
            // 根据当前线程的id设置当前线程的名称
            Thread.currentThread.name = "线程${Thread.currentThread.id}"
            println("${Thread.currentThread.name} 正在执行中")
        }

        // 将子线程对应的Future实例添加到futureArrayList中
        futureArrayList.append(future)
    }

    // 等待所有子线程执行结束
    for (future in futureArrayList) {
        future.get()  // 阻塞主线程，直到future对应的子线程执行结束
        println("${future.thread.name} 执行结束")
    }
}
