/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */
 
import std.sync.Monitor
import std.collection.ArrayList
import std.time.DateTime

// 表示生产者-消费者的类
class DatabaseLogBufferSimulation {
    let totalLogs: Int64
    let bufferCapacity = 5  // 缓冲区容量
    let logBuffer = ArrayList<String>()  // 缓冲区
    var isProducing = true  // 控制备份线程的运行
    let monitor = Monitor()  // 创建一个Monitor实例

    init(totalLogs: Int64) {
        this.totalLogs = totalLogs
    }

    // 向缓冲区添加日志数据（生产者）
    func produceLog() {
        synchronized(monitor) {
            for (i in 1..=totalLogs) {
                while (logBuffer.size == bufferCapacity) {
                    monitor.wait()  // 缓冲区已满，等待备份
                }

                let logData = "记录${i} ${DateTime.now()}"
                logBuffer.append(logData)  // 将日志数据添加到缓冲区
                if (logBuffer.size == bufferCapacity) {
                    monitor.notify()  // 通知消费者备份数据
                }
            }
            stopProducing()
        }
    }

    // 模拟备份数据（消费者）
    func backupLogs() {
        synchronized(monitor) {
            while (isProducing || !logBuffer.isEmpty()) {
                while (logBuffer.size < bufferCapacity && isProducing) {
                    monitor.wait()  // 如果缓冲区未满且正在生产日志数据则等待
                }

                // 使用println函数将缓冲区的内容一次性输出，模拟备份操作
                println("\n正在备份数据...")
                for (log in logBuffer) {
                    println(log)
                }
                logBuffer.clear()  // 备份完成后清空缓冲区
                monitor.notify()  // 通知生产者生产数据
            }
        }
    }

    // 设置停止生产日志数据的标志
    func stopProducing() {
        isProducing = false  // 不再生产日志数据
        synchronized(monitor) {
            monitor.notifyAll()  // 确保所有等待的线程可以退出
        }
    }
}

main() {
    // 创建一个DatabaseLogBufferSimulation实例
    let dbLogBufferSim = DatabaseLogBufferSimulation(12)

    // 创建一个生产者线程
    let producerFuture = spawn {
        dbLogBufferSim.produceLog()
    }

    // 创建一个消费者线程
    let consumerFuture = spawn {
        dbLogBufferSim.backupLogs()
    }

    producerFuture.get()
    consumerFuture.get()
}
