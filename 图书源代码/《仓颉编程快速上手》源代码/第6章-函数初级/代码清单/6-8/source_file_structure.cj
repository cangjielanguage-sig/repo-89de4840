/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

var i = 100  // 全局变量i
var j = 90   // 全局变量j

// 全局函数fn1
func fn1() {
    var x = 80  // 局部变量x

    // 局部函数fn3
    func fn3() {
        var y = 70  // 局部变量y
        println("fn1中的局部函数fn3")
    }
}

// 全局函数fn2
func fn2() {}

// 自定义类型：class类型C
class C {
    var m = 60  // 成员变量m

    // 成员函数fn4
    func fn4() {
        var z = 50  // 局部变量z
        println("C中的成员函数fn4")
    }
}

// 自定义类型：struct类型S
struct S {}

main() {}
