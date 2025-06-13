/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

import std.sync.{ReentrantMutex, sleep}
import std.time.Duration
import std.format.Formatter

// 表示账户
class Account {
    var balance: Float64  // 表示账户余额

    init(balance: Float64) {
        this.balance = balance
    }

    // 存款
    func deposit(amount: Float64) {
        balance += amount
    }

    // 取款
    func withdraw(amount: Float64) {
        balance -= amount
    }
}

main() {
    let accountA = Account(2000.00)  // 创建一个初始余额为2000元的账户A
    let accountB = Account(3000.00)  // 创建一个初始余额为3000元的账户B

    let reentrantMutexA = ReentrantMutex()  // 可重入互斥锁A，用于账户A
    let reentrantMutexB = ReentrantMutex()  // 可重入互斥锁B，用于账户B

    // 在线程1中，账户A转账给账户B
    let future1 = spawn {
        synchronized(reentrantMutexA) {
            println("线程1：获得锁A")
            sleep(Duration.second)  // 故意延迟1秒，确保线程2获得锁B

            synchronized(reentrantMutexB) {
                println("线程1：获得锁B")
                accountA.withdraw(100.00)  // 账户A取款100元
                accountB.deposit(100.00)  // 账户B存款100元
            }
        }
    }

    // 在线程2中，账户B转账给账户A
    let future2 = spawn {
        synchronized(reentrantMutexB) {
            println("线程2：获得锁B")
            sleep(Duration.second)  // 故意延迟1秒，确保线程1获得锁A

            synchronized(reentrantMutexA) {
                println("线程2：获得锁A")
                accountB.withdraw(300.00)  // 账户B取款300元
                accountA.deposit(300.00)  // 账户A存款300元
            }
        }
    }

    // 阻塞主线程，等待线程1和线程2都结束
    future1.get()
    future2.get()

    println("账户A余额：${accountA.balance.format(".2")}")
    println("账户B余额：${accountB.balance.format(".2")}")
}
