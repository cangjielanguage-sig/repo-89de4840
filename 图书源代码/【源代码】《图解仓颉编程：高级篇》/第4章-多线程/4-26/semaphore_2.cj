/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */
 
import std.sync.Semaphore
import std.collection.ArrayList

// 全局变量clickCount存储页面的点击次数，模拟开始时页面已经被点击了6800次
var clickCount = 6800
let semaphore = Semaphore(1)  // 创建Semaphore实例，内部计数器初始值为1

main() {
    let futureArrayList = ArrayList<Future<Unit>>()

    // 创建2000个子线程
    for (_ in 0..2000) {
        let future = spawn {
            semaphore.acquire()  // 获取许可
            clickCount++  // 临界区代码
            semaphore.release()  // 释放许可
        }

        futureArrayList.append(future)
    }

    for (future in futureArrayList) {
        future.get()
    } 

    println("最终点击次数：${clickCount}")  // 输出最终点击次数
}
