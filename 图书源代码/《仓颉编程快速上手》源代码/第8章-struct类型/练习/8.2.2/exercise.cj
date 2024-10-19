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

    // mut函数
    mut func setWidth(width: Int64) {     
        this.width = width
    }
    
    // mut函数
    mut func setHeight(height: Int64) {   
        this.height = height
    }
}

main() {
    // 创建Rectangle的实例
    var rect1 = Rectangle(3, 5)
    var rect2 = rect1
    println("rect1：\n\t宽度为：${rect1.propWidth}\t高度为：${rect1.propHeight}")
    println("rect2：\n\t宽度为：${rect2.propWidth}\t高度为：${rect2.propHeight}")

    // 通过mut函数修改rect1的实例成员变量width和height
    rect1.setWidth(4)
    rect1.setHeight(6)
    println("\nrect1：\n\t宽度为：${rect1.propWidth}\t高度为：${rect1.propHeight}")
    println("rect2：\n\t宽度为：${rect2.propWidth}\t高度为：${rect2.propHeight}")

    // 通过mut函数修改rect2的实例成员变量width和height
    rect2.setWidth(8)
    rect2.setHeight(10)
    println("\nrect1：\n\t宽度为：${rect1.propWidth}\t高度为：${rect1.propHeight}")
    println("rect2：\n\t宽度为：${rect2.propWidth}\t高度为：${rect2.propHeight}")
}
