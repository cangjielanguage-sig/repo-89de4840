/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

// 包外不可见的类型C
class C {}

// 包外不可见的顶层函数fn3
func fn3() {}

// 在public顶层函数的函数体中，可以使用包外不可见的类型C
public func fn4() {
    let c: C = C()
}

// 在public顶层函数的函数体中，可以使用包外不可见的顶层函数fn3
public func fn5() {
    fn3
}
