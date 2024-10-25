/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */
 
import std.sync.Monitor

// 表示生产者-消费者的类
class ProducerConsumer {
    let totalProducts: Int64  // 预计生产的产品总数
    var isAvailable = false  // 表示是否已经生产了产品且还未被消费
    let monitor = Monitor()  // 创建一个Monitor实例

    init(count: Int64) {
        totalProducts = count
    }

    // 创建一个线程用于生产产品
    func produce() {
        spawn {
            for (no in 1..=totalProducts) {
                synchronized(monitor) {
                    while (isAvailable) {
                        monitor.wait()  // 等待消费者消费产品
                    }

                    // 生产产品
                    println("已生产产品编号：${no}")
                    isAvailable = true
                    monitor.notify()  // 通知消费者产品已生产
                }
            }
        }
    }

    // 创建一个线程用于消费产品
    func consume() {
        spawn {
            for (no in 1..=totalProducts) {
                synchronized(monitor) {
                    while (!isAvailable) {
                        monitor.wait()  // 等待生产者生产产品
                    }

                    // 消费产品
                    println("已消费产品编号：${no}")
                    isAvailable = false
                    monitor.notify()  // 通知生产者产品已消费
                }
            }
        }
    }
}

main() {
    // 创建一个预计生产5件产品的ProducerConsumer实例
    let producerConsumer = ProducerConsumer(5)

    // 创建生产者线程
    let producerFuture = producerConsumer.produce()
    // 创建消费者线程
    let consumerFuture = producerConsumer.consume()

    producerFuture.get()
    consumerFuture.get()
}
