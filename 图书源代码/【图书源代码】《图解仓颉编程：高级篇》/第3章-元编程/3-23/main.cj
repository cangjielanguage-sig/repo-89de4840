/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */
 
import std.collection.HashMap
import std.time.*  // 计算运行时间需要使用包time中的相关顶层声明

import my_macros.Memoized

@Memoized[true]
func fibonacci(n: Int64): Int64 {
    if (n == 1 || n == 2) {
        return 1
    }

    fibonacci(n - 1) + fibonacci(n - 2)
}

// 计算函数fibonacci的运行时间
func calculateRunTime(n: Int64) {
    let startTime = DateTime.now()
    let fib = fibonacci(n)
    let endTime = DateTime.now()
    println("运行时间：${(endTime - startTime).toMicroseconds()} us")
    println("Fib(${n}): ${fib}\n")
}

main() {
    calculateRunTime(35)
    calculateRunTime(20)
    calculateRunTime(40)
    calculateRunTime(30)
}
