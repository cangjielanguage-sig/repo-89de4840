/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

enum Functions {
    | Square | Negate
}

func applyFunction(number: Int64, fn: Functions): Int64 {
    // 嵌套函数square，用于求number的平方
    func square() {
        number ** 2
    }

    // 嵌套函数negate，用于求number的负值
    func negate() {
        -number
    }

    // 根据fn的取值决定调用函数square还是函数negate
    match (fn) {
        case Square => square()
        case Negate => negate()
    }
}

main() {
    println(applyFunction(3, Square))
    println(applyFunction(-6, Negate))
}
