/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

// 表示二维向量的类
class Vector2D {
    var x: Int64  // 表示向量的x值
    var y: Int64  // 表示向量的y值

    init(x: Int64, y: Int64) {
        this.x = x
        this.y = y
    }

    // 对一元操作符“-”进行重载
    operator func -(): Vector2D {
        Vector2D(-x, -y)
    }

    // 对二元操作符“+”进行重载
    operator func +(rhs: Vector2D): Vector2D {
        Vector2D(this.x + rhs.x, this.y + rhs.y)
    }
    
    // 对二元操作符“-”进行重载
    operator func -(rhs: Vector2D): Vector2D {
        Vector2D(this.x - rhs.x, this.y - rhs.y)
    }
}

main() {
    let vector1 = Vector2D(3, 4)
    let vector2 = Vector2D(2, 2)
    let vector3 = vector1 - vector2
    println("vector3:(${vector3.x}, ${vector3.y})")
}
