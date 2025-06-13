/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

enum Funcs {
    Double | Triple
}

func applyFunc(number: Int64, fn: Funcs) {
    // 嵌套函数double
    func double() {
        number * 2
    }

    // 嵌套函数triple
    func triple() {
        number * 3
    }

    // 根据fn的取值决定调用函数double还是triple
    match (fn) {
        case Double => double()
        case Triple => triple()
    }
}

main() {
    println(applyFunc(9, Double))
    println(applyFunc(9, Triple))
}
