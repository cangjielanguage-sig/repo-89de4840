/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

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
