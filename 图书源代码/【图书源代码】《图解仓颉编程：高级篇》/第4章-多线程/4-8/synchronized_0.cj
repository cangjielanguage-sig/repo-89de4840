/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */
 
import std.sync.ReentrantMutex
import std.collection.ArrayList

var clickCount = 6800  // 全局变量clickCount存储页面的点击次数
let reentrantMutex = ReentrantMutex()  // 创建一个可重入互斥锁

main() {
    // 创建一个ArrayList来存储所有子线程对应的Future实例
    let futureArrayList = ArrayList<Future<Unit>>()

    // 创建2000个子线程
    for (_ in 0..2000) {
        let future = spawn {
            // 使用synchronized自动管理锁
            synchronized(reentrantMutex) {
                clickCount++  // 在每个子线程中增加点击次数
            }
        }

        // 将子线程对应的Future实例添加到futureArrayList中
        futureArrayList.append(future)
    }

    // 等待所有子线程执行结束
    for (future in futureArrayList) {
        future.get()  // 阻塞主线程，直到future对应的子线程执行结束
    }

    println("最终点击次数：${clickCount}")  // 输出最终点击次数
}
