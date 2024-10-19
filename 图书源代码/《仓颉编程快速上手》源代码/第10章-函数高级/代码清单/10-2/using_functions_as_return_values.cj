/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

enum Functions {
    | Square | Negate
}

// 求一个Int64类型的数的平方
func square(number: Int64) {
    number ** 2
}

// 求一个Int64类型的数的负值
func negate(number: Int64) {
    -number
}

// 函数getFunction的类型为(Functions) -> (Int64) -> Int64
func getFunction(fn: Functions): (Int64) -> Int64 {
    // 根据fn的取值决定返回函数square还是函数negate
    match (fn) {
        // 将函数作为返回值
        case Square => square
        case Negate => negate
    }
}

main() {
    println(getFunction(Square)(3))
    println(getFunction(Negate)(-6))
}
