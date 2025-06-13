/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

enum Funcs {
    Double | Triple
}

func applyFunc(number: Int64, fn: (Int64) -> Int64) {
    fn(number)
}

func getFunc(fn: Funcs): (Int64) -> Int64 {
    match (fn) {
        // 将lambda表达式作为函数返回值
        case Double => {number => number * 2}
        case Triple => {number => number * 3}
    }
}

main() {
    // 将lambda表达式作为实参调用函数applyFunc
    println(applyFunc(9) {number => number * 2})
    println(applyFunc(9) {number => number * 3})

    // 调用函数getFunc，在函数getFunc中，将lambda表达式作为函数返回值
    println(getFunc(Double)(9))
    println(getFunc(Triple)(9))
}
