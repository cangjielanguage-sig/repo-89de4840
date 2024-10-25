/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */
 
import std.sync.*
import std.collection.ArrayList
import std.time.Duration

// 配置管理器
class ConfigurationManager {
    private var configData = "Initial Config"  // 配置数据

    let readWriteMutex = ReentrantReadWriteMutex()  // 可重入读写锁
    let readMtx = readWriteMutex.readMutex  // 读锁
    let writeMtx = readWriteMutex.writeMutex  // 写锁

    // 更新并立即读取配置
    func updateAndReadConfig(newData: String) {
        synchronized(writeMtx) {  // 获取写锁，更新配置
            configData = newData
            println("线程${Thread.currentThread.id} 配置更新为：${configData}")

            // 在释放写锁之前获取读锁，开始锁降级
            readMtx.lock()
        }

        // 读取配置，此时其他写操作被阻塞，但可以与其他读操作并发
        println("最新的配置为：${configData}")
        readMtx.unlock()  // 释放读锁
    }

    // 读取配置
    func readConfig() {
        synchronized(readMtx) {  // 获取读锁
            println("线程${Thread.currentThread.id} 配置为：${configData}")
        }
    }
}

main() {
    let cfgManager = ConfigurationManager()  // 创建一个配置管理器实例
    let futureArrayList = ArrayList<Future<Unit>>()  // 存储所有线程

    // 创建一个写线程
    let writeFuture1 = spawn {
        cfgManager.updateAndReadConfig("New Config")
    }
    futureArrayList.append(writeFuture1)

    // 再创建一个写线程
    let writeFuture2 = spawn {
        sleep(Duration.second)  // 保证writeFuture1一定可以获得写锁

        cfgManager.updateAndReadConfig("TEST")
    }
    futureArrayList.append(writeFuture2)

    // 创建3个读线程
    for (_ in 0..3) {
        let readFuture = spawn {
            sleep(Duration.second)  // 保证writeFuture1一定可以获得写锁

            cfgManager.readConfig()
        }
        futureArrayList.append(readFuture)
    }

    // 等待所有线程执行结束
    for (future in futureArrayList) {
        future.get()
    }
}
