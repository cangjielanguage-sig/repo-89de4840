/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

var x = "test"

func fn1() {
    println(x)

    var x = 10  // 局部变量x的作用域从此处开始
    println(x)
}

func fn2() {
    println(x)
}

main() {
    fn1()
    fn2()
    println(x)
}
