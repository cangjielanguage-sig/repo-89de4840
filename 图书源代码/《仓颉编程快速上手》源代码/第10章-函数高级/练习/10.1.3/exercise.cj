/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

func double(number: Int64) {
    number * 2
}

func triple(number: Int64) {
    number * 3
}

func applyFunc(number: Int64, fn: (Int64) -> Int64) {
    fn(number)
}

main() {
    println(applyFunc(9, double))
    println(applyFunc(9, triple))
}
