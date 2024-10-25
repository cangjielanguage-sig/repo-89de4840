/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

public class TestResource {
    // closed为true表示关闭状态，为false表示打开状态；初始时资源为打开状态
    private var closed = false

    // 关闭资源
    public func close() {
        if (!closed) {
            closed = true
            println("TestResource：关闭资源成功")
        } else {
            // 如果当前TestResource实例已经被关闭，输出提示信息
            println("TestResource：关闭资源失败，资源已关闭")
        }
    }

    public func isClosed() {
        closed
    }

    // 其他成员略
}

main() {
    let resource = TestResource()

    // 使用普通try表达式手动管理资源
    try {
        println("resource是否被关闭：${resource.isClosed()}")
    } finally {
        resource.close()  // 在finally块中关闭资源
    }

    println("resource是否被关闭：${resource.isClosed()}")
    resource.close()  // 再次尝试关闭资源
}
