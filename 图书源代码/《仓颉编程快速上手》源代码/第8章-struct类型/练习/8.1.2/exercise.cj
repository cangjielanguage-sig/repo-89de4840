/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

struct Rectangle {
    private var width: Int64    // 成员变量
    private var height: Int64   // 成员变量

    // 构造函数
    init(width: Int64, height: Int64) {
        this.width = width
        this.height = height
    }

    // width对应的成员属性
    mut prop propWidth: Int64 {
        get() {
            width
        }

        set(width) {
            this.width = width
        }
    }

    // height对应的成员属性
    mut prop propHeight: Int64 {
        get() {
            height
        }

        set(height) {
            this.height = height
        }
    }

    // 成员函数
    func calcArea() {
        width * height
    }
}

main() {
    // 创建Rectangle的实例
    var rect = Rectangle(3, 5)

    // 访问成员属性propWidth
    println("矩形的宽原为：${rect.propWidth}")
    rect.propWidth = 4
    println("矩形的宽现为：${rect.propWidth}")

    // 访问成员属性propHeight
    println("矩形的高原为：${rect.propHeight}")
    rect.propHeight = 8
    println("矩形的高现为：${rect.propHeight}")

    // 调用成员函数calcArea
    println("矩形的面积为：${rect.calcArea()}")
}
