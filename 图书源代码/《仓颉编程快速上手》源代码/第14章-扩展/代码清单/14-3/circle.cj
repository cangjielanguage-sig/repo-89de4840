/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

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

main() {
    let circle = Circle(3)
    circle.printRadius()

    circle.updateRadius(5)
    circle.printRadius()
}
