/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

// 求一个Int64类型的数的平方
func square(number: Int64) {
    number ** 2
}

// 求一个Int64类型的数的负值
func negate(number: Int64) {
    -number
}

// 函数applyFunction的类型为(Int64, (Int64) -> Int64) -> Int64
func applyFunction(number: Int64, fn: (Int64) -> Int64): Int64 {
    fn(number)
}

main() {
    // 将函数作为实参
    println(applyFunction(3, square))
    println(applyFunction(-6, negate))
}
