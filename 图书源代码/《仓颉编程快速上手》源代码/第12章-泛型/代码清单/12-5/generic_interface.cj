/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

// 表示二维向量的类
class Vector2D <: Equatable<Vector2D> {
    var x: Int64  // 表示向量的x值
    var y: Int64  // 表示向量的y值

    init(x: Int64, y: Int64) {
        this.x = x
        this.y = y
    }

    public operator func ==(rhs: Vector2D) {
        this.x == rhs.x && this.y == rhs.y
    }

    public operator func !=(rhs: Vector2D) {
        !(this == rhs)
    }
}

main() {
    let vector1 = Vector2D(3, 4)
    let vector2 = Vector2D(4, 5)
    let vector3 = Vector2D(3, 4)
    println(vector1 == vector2)
    println(vector2 != vector3)
    println(vector1 == vector3)
}
