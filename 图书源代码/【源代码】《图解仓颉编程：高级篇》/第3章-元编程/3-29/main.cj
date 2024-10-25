/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */
 
import std.format.Formatter

import my_macros.GetMemberInfo

@GetMemberInfo
public class BankAccount {
    var currentBalance: Float64  // 活期余额
    var fixedBalance: Float64    // 定期余额
    @Attribute["Skip"] var interestRate: Float64 = 0.002  // 年利率

    init(currentBalance: Float64, fixedBalance: Float64) {
        this.currentBalance = currentBalance
        this.fixedBalance = fixedBalance
    }

    // 存款到活期余额
    func deposit(amount: Float64): Bool {
        if (amount > 0.0) {
            currentBalance += amount
            println("存款：${amount.format(".2")}元")
            true
        } else {
            println("存款失败，错误的金额！")
            false
        }
    }

    // 从活期余额取款
    func withdraw(amount: Float64): Bool {
        if (amount > 0.0 && amount <= currentBalance) {
            currentBalance -= amount
            println("取款：${amount.format(".2")}元")
            true
        } else {
            println("取款失败，错误的金额或余额不足！") 
            false
        }
    }

    // 设置年利率
    @Attribute["Skip"]
    func setInterestRate(newRate: Float64) {
        if (newRate >= 0.0 && newRate <= 1.0) {
            interestRate = newRate
        } else {
            println("数据错误！")
        }
    }
}

main() {
    let bankAccount = BankAccount(2100.0, 30000.0)
    bankAccount.deposit(1500.0)   // 存款到活期余额
    bankAccount.withdraw(2000.0)  // 从活期余额取款
    bankAccount.setInterestRate(0.0021)  // 设置年利率
    println("年利率：${bankAccount.interestRate.format(".4")}")
}
