/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

// 计算2个整数（Int64类型）的商
func divide(a: Int64, b: Int64) {
    var result: ?Int64 = None

    // 使用普通try表达式捕捉异常
    try {
        result = a / b  // 可能抛出异常的代码
    } catch (e: ArithmeticException) {
        println(e)  // 输出异常类型名以及异常信息
    } finally {
        println("运算结束")
    }

    result
}

main() {
    var optResult = divide(6, 3)  // 调用函数divide
    if (let Some(result) <- optResult) {
        println("运算结果为：${result}\n")
    } else {
        println("参数错误，运算失败\n")
    }

    optResult = divide(6, 0)  // 再次调用函数divide，第2个实参为0
    if (let Some(result) <- optResult) {
        println("运算结果为：${result}")
    } else {
        println("参数错误，运算失败")
    }
}
