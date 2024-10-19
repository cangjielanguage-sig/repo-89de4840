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
