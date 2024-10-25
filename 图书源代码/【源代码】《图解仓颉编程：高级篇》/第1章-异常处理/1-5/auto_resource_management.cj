/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

public class TestResource <: Resource {
    // closed为true表示关闭状态，为false表示打开状态；初始时资源为打开状态
    private var closed = false

    // 关闭资源
    public func close() {
        if (!closed) {
            closed = true
            println("TestResource：关闭资源成功")
        }
    }

    public func isClosed() {
        println("TestResource的isClosed函数被调用")
        closed
    }

    // 输出TestResource类的信息
    public func printInfo() {
        println("class TestResource <: Resource")
    }

    // 更改closed值
    public func changeClosed(closed: Bool) {
        this.closed = closed
    }

    // 其他成员略
}

main() {
    // 使用try-with-resources自动管理资源
    try (resource = TestResource()) {
        resource.printInfo()
    }
}
