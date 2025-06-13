/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

import std.format.*
import std.math.MathExtension

class Circle {
    private var radius: Int64  // 圆的半径

    init(radius: Int64) {
        this.radius =radius
    }

    mut prop propRadius: Int64 {
        get() {
            radius
        }

        set(radius) {
            this.radius = radius
        }
    }

    func updateRadius(radius: Int64) {
        propRadius = radius
    }
}

extend Circle {
    public func printRadius() {
        println("半径：${this.propRadius}")  // this可以省略
    }
}

extend Circle {
    public func calcArea() {
        printRadius()
        Float64.PI * Float64(propRadius) ** 2  // Float64.PI表示圆周率
    }
}

interface Calculable {
    // 计算面积
    func calcArea(): Float64

    // 计算周长
    func calcPerimeter(): Float64
}

// 同时实现2个接口的接口扩展
extend Circle <: ToString & Calculable {
    // 实现ToString接口中的toString函数
    public func toString() {
        "Circle(${propRadius})"
    }

    // 实现接口Calculable中的函数calcPerimeter 
    public func calcPerimeter() {
        Float64.PI * Float64(2 * propRadius)
    }
}

main() {
    let circle = Circle(3)
    println(circle)
    println("面积：${circle.calcArea().format(".2")}")
    println("周长：${circle.calcPerimeter().format(".2")}")
}
