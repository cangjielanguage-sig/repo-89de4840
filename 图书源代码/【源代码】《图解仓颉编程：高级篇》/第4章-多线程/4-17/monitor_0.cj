/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */
 
import std.sync.{Monitor, sleep}
import std.time.Duration

let monitor = Monitor()  // 创建一个Monitor实例
var flag = false  // 表示条件是否满足的标志

main() {
    let futureA = spawn {
        sleep(Duration.second)  // 确保线程B先获得锁

        synchronized(monitor) {
            println("线程A 已创建")
            flag = true
            monitor.notify()  // 调用notify函数通知futureB
            println("线程A 执行完毕")
        }
    }

    let futureB = spawn {
        synchronized(monitor) {
            println("线程B 已创建")
            while (!flag) {
                monitor.wait()  // 调用wait函数等待futureA的通知
            }
            println("线程B 已被唤醒")
        }
    }

    futureA.get()
    futureB.get()
}
