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

    mut func setRadius(radius: Float64) {
        this.radius = radius
    }
}

main() {
    var circle = Circle(3.0)
    println("圆的半径原为：${circle.propRadius.format(".2")}")
    println("圆的面积原为：${circle.calcArea().format(".2")}")

    // 通过mut函数修改实例成员变量
    circle.setRadius(3.5)
    println("圆的半径现为：${circle.propRadius.format(".2")}")
    println("圆的面积现为：${circle.calcArea().format(".2")}")
}
