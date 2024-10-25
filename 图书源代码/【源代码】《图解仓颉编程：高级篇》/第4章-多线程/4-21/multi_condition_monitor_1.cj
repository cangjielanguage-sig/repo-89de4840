/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */
 
import std.sync.{MultiConditionMonitor, ConditionID, sleep}
import std.collection.ArrayList
import std.time.Duration
import std.random.Random

// 打印队列
class PrintQueue {
    let capacity: Int64  // 打印队列的缓冲区大小
    let queue = ArrayList<String>()  // 打印队列
    var isAllPrintJobsSubmitted = false  // 表示打印任务是否全部提交
    let condMonitor = MultiConditionMonitor()
    let notFull: ConditionID  // 表示打印队列不满，对应生产者线程
    let notEmpty: ConditionID  // 表示打印队列不空，对应消费者线程

    init(capacity: Int64) {
        this.capacity = capacity

        synchronized(condMonitor) {
            notFull = condMonitor.newCondition()
            notEmpty = condMonitor.newCondition()
        }
    }

    // 提交打印任务到打印队列（生产者）
    func submitPrintJob(no: Int64, job: String) {
        synchronized(condMonitor) {
            while (queue.size == capacity) {
                // 打印队列已满，将当前线程加入notFull的等待队列
                condMonitor.wait(notFull)
            }

            queue.append(job)
            println("应用程序${no} 提交了 ${job}")
            condMonitor.notifyAll(notEmpty)  // 通知所有消费者线程开始打印
        }
    }

    // 检索打印任务（消费者）
    func retrievePrintJob(no: Int64) {
        while (!isAllPrintJobsSubmitted || !queue.isEmpty()) {
            var job = ""
            synchronized(condMonitor) {
                while (queue.isEmpty() && !isAllPrintJobsSubmitted) {
                    // 打印队列中没有打印任务且还有任务没提交，将当前线程加入notEmpty的等待队列
                    condMonitor.wait(notEmpty)
                }

                job = queue.remove(0)  // 从打印队列的开头取出一个打印任务
                condMonitor.notifyAll(notFull)  // 通知所有生产者线程继续提交打印任务
            }

            // 在某台打印机已经开始打印工作时释放锁给其他线程
            printing(no, job)
        }
    }

    // 打印文档
    func printing(no: Int64, job: String) {
        println("打印机${no} 正在打印 ${job}")
        // 模拟打印时间
        sleep(Duration.millisecond * (Random().nextInt64(3000) + 2000))
    }

    // 设置停止生产的标志，通知所有消费者线程
    func stopProducing() {
        isAllPrintJobsSubmitted = true
        synchronized(condMonitor) {
            condMonitor.notifyAll(notEmpty)  // 通知所有打印机
        }
    }
}

main() {
    let printQueue = PrintQueue(4)  // 创建一个缓冲区大小为4的打印队列
    let futureArrayList1 = ArrayList<Future<Unit>>()  // 存储生产者线程
    let futureArrayList2 = ArrayList<Future<Unit>>()  // 存储消费者线程

    // 创建5个生产者线程
    for (i in 1..=5) {
        let future = spawn {
            // 每个线程提交2个打印作业
            for (j in 1..=2) {
                printQueue.submitPrintJob(i, "文档${i}-${j}")
                // 隔一段时间提交一个打印任务
                sleep(Duration.millisecond * Random().nextInt64(2000))
            }
        }
        futureArrayList1.append(future)
    }

    // 创建3个打印线程，代表3台打印机
    for (i in 1..=3) {
        let future = spawn {
            printQueue.retrievePrintJob(i)
        }
        futureArrayList2.append(future)
    }

    for (future in futureArrayList1) {
        future.get()
    }
    printQueue.stopProducing()  // 所有打印任务都已经提交

    for (future in futureArrayList2) {
        future.get()
    }
}
