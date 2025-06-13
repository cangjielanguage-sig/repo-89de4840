/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

main() {
    // 声明并初始化一个ThreadLocal类型的变量
    let threadLocal = ThreadLocal<Int64>()

    // 创建子线程1
    let future1 = spawn {
        threadLocal.set(10)  // 设置子线程1的线程局部变量的值

        // 获取并输出子线程1的线程局部变量的值
        if (let Some(value) <- threadLocal.get()) {
            println("子线程1：${value}")
        } else {
            println("子线程1：None")
        }
    }

    // 创建子线程2
    let future2 = spawn {
        threadLocal.set(20)  // 设置子线程2的线程局部变量的值

        // 获取并输出子线程2的线程局部变量的值
        if (let Some(value) <- threadLocal.get()) {
            println("子线程2：${value}")
        } else {
            println("子线程2：None")
        }
    }

    future1.get()
    future2.get()
}
