/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

interface Shape {
    func printName(): Unit
    mut func setColor(color: String): Unit
}

struct Rectangle <: Shape {
    var color: String

    init(color: String) {
        this.color = color
    }

    public func printName() {
        println("矩形")
    }

    public mut func setColor(color: String) {
        this.color = color
    }
}

main() {
    var rect = Rectangle("red")
    rect.printName()
    println(rect.color)

    rect.setColor("blue")
    println(rect.color)
}
