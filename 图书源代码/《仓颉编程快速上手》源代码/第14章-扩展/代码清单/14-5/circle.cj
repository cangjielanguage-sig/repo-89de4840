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

// 接口扩展
extend Circle <: ToString {
    // 实现ToString接口中的toString函数
    public func toString() {
        "Circle(${propRadius})"
    }
}

main() {
    let circle = Circle(3)

    // 由于Circle实现了ToString接口，因此可以直接用println输出Circle实例
    println(circle)
}
