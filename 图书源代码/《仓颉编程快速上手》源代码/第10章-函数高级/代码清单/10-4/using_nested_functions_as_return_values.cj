/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

enum Functions {
    | Square | Negate
}

func getFunction(fn: Functions): (Int64) -> Int64 {
    // 嵌套函数square，用于求number的平方
    func square(number: Int64) {
        number ** 2
    }

    // 嵌套函数negate，用于求number的负值
    func negate(number: Int64) {
        -number
    }

    // 将嵌套函数作为返回值，根据fn的取值决定返回函数square还是函数negate
    match (fn) {
        case Square => square
        case Negate => negate
    }
}

main() {
    println(getFunction(Square)(3))
    println(getFunction(Negate)(-6))
}
