/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

enum Funcs {
    Double | Triple
}

func applyFunc(fn: Funcs) {
    // 嵌套函数double
    func double(number: Int64) {
        number * 2
    }

    // 嵌套函数triple
    func triple(number: Int64) {
        number * 3
    }

    // 将函数作为返回值，根据fn的取值决定返回函数double还是triple
    match (fn) {
        case Double => double
        case Triple => triple
    }
}

main() {
    println(applyFunc(Double)(9))
    println(applyFunc(Triple)(9))
}
