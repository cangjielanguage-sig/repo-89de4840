/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

enum Funcs {
    Double | Triple
}

func double(number: Int64) {
    number * 2
}

func triple(number: Int64) {
    number * 3
}

func getFunc(fn: Funcs): (Int64) -> Int64 {
    match (fn) {
        case Double => double
        case Triple => triple
    }
}

main() {
    println(getFunc(Double)(9))
    println(getFunc(Triple)(9))
}
