/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

import std.format.*

struct Circle {
    private var radius: Float64  // 成员变量

    // 构造函数
    init(radius: Float64) {
        this.radius = radius
    }

    // 成员属性
    mut prop propRadius: Float64 {
        get() {
            radius
        }

        set(radius) {
            this.radius = radius
        }
    }

    // 成员函数
    func calcArea() {
        3.14 * radius * radius
    }
}

main() {
    let circle1 = Circle(3.0)  // 不可变变量
    var circle2 = circle1  // 可变变量
    var circle3 = circle1  // 可变变量
    println("circle1的半径为：${circle1.propRadius.format(".2")}")
    println("circle2的半径为：${circle2.propRadius.format(".2")}")
    println("circle3的半径为：${circle3.propRadius.format(".2")}")

    // 修改circle2的半径
    circle2.propRadius = 3.5
    println("\ncircle1的半径为：${circle1.propRadius.format(".2")}")
    println("circle2的半径为：${circle2.propRadius.format(".2")}")
    println("circle3的半径为：${circle3.propRadius.format(".2")}")

    // 修改circle3的半径
    circle3.propRadius = 4.0
    println("\ncircle1的半径为：${circle1.propRadius.format(".2")}")
    println("circle2的半径为：${circle2.propRadius.format(".2")}")
    println("circle3的半径为：${circle3.propRadius.format(".2")}")
}
