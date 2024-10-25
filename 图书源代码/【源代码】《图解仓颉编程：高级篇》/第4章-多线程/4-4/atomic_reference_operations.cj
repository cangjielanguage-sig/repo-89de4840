/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

import std.sync.AtomicReference
import std.collection.ArrayList

// 使用AtomicReference类型来安全地处理缓存对象
let cacheAtomicRef = AtomicReference(CacheObject(""))

// 模拟缓存对象的类
class CacheObject {
    var data: String

    init(data: String) {
        this.data = data
    }
}

// 更新缓存对象
func updateCache(data: String) {
    while (true) {
        let expectedCache = cacheAtomicRef.load()
        let newCache = CacheObject(data)
        if (cacheAtomicRef.compareAndSwap(expectedCache, newCache)) {
            println("缓存更新为：" + newCache.data)
            break
        }
    }
}

main() {
    // 创建一个ArrayList来存储所有子线程对应的Future实例
    let futureArrayList = ArrayList<Future<Unit>>()

    // 模拟从不同线程更新缓存
    for (i in 1..=3) {
        let future = spawn {
            updateCache(i.toString())
        }

        // 将子线程对应的Future实例添加到futureArrayList中
        futureArrayList.append(future)
    }

    // 等待所有子线程执行结束
    for (future in futureArrayList) {
        future.get()  // 阻塞主线程，直到future对应的子线程执行结束
    }
}
