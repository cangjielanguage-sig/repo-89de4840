/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */
 
import std.sync.ReentrantMutex
import std.format.Formatter

// 表示家庭基金
class FamilyFund {
    private var balance: Float64  // 表示账户余额
    private let reentrantMutex = ReentrantMutex()  // 创建一个可重入互斥锁

    init(balance: Float64) {
        this.balance = balance
    }

    // 存款
    func deposit(amount: Float64) {
        reentrantMutex.lock()  // 获取锁，确保存款操作是原子的

        // 存款并输出存款后的余额
        balance += amount
        println("存入：${amount.format(".2")}，余额：${balance.format(".2")}")

        reentrantMutex.unlock()  // 释放锁
    }

    // 判断余额是否充足
    func hasSufficientFunds(amount: Float64) {
        var isSufficient = false  // 标记是否余额充足

        reentrantMutex.lock()  // 获取锁，确保余额检查是原子的
        if (balance >= amount) {
            isSufficient = true  // 如果余额大于等于取款金额则标记为余额充足
        }
        reentrantMutex.unlock()  // 释放锁

        return isSufficient
    }

    // 取款
    func withdraw(amount: Float64) {
        reentrantMutex.lock()  // 获取锁，确保取款操作是原子的

        // 在已经获得锁的情况下再次获取锁
        if (hasSufficientFunds(amount)) {
            // 如果余额充足则取款并输出取款后的余额
            balance -= amount
            println("提取：${amount.format(".2")}，余额：${balance.format(".2")}")
        } else {
            // 如果余额不足则输出提示信息
            println("余额不足！余额：${balance.format(".2")}")
        }

        reentrantMutex.unlock()  // 释放锁
    }
}

main() {
    let familyFund = FamilyFund(2000.00)  // 创建一个初始余额为2000元的家庭基金

    // 妈妈在一个线程中存5000元
    let futureMom = spawn {
        familyFund.deposit(5000.00)
    }

    // 爸爸在另一个线程中取1800元
    let futureDad = spawn {
        familyFund.withdraw(1800.00)
    }

    // 阻塞主线程，等待存款和取款的线程都结束
    futureMom.get()
    futureDad.get()
}
