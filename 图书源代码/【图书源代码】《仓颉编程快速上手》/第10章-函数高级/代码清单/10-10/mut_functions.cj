/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

struct Rectangle {
    var width: Int64
    var height: Int64

    init(width: Int64, height: Int64) {
        this.width = width
        this.height = height
    }

    mut func setSize(width: Int64, height: Int64) {
        this.width = width
        this.height = height
    }
}

main() {
    var rect = Rectangle(3, 4)
    println("修改前：\n\t宽：${rect.width}\t高：${rect.height}")

    // 通过mut函数修改struct实例
    rect.setSize(5, 6)
    println("修改后：\n\t宽：${rect.width}\t高：${rect.height}")
}
