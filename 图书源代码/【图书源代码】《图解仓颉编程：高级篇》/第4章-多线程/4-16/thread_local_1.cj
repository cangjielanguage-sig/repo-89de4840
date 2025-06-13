/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

// 表示用户会话
class Session {
    let userId: String  // 用户Id
 
    // 构造函数
    init(userId: String) {
        this.userId = userId
    }

    // 其他用户会话相关的成员略
}

// 管理当前线程的用户会话
class UserSessionManager {
    // 使用ThreadLocal存储每个线程的用户会话
    private static let USER_SESSION = ThreadLocal<Session>()

    // 设置当前线程中线程局部变量的值
    static func setUserSession(session: Session) {
        USER_SESSION.set(session)
    }

    // 获取当前线程中线程局部变量的值
    static func getUserSession() {
        USER_SESSION.get()
    }
}

// 处理Web应用请求
func handleRequest(userId: String) {
    let session = Session(userId)  // 创建用户会话
    UserSessionManager.setUserSession(session)  // 将线程局部变量的值设置为session

    // 在处理请求的过程，可以方便地获取当前线程的用户会话信息
    processing1()
    processing2()
}

// 模拟使用当前线程的用户会话信息做一些工作
func processing1() {
    // 获取当前线程的用户会话信息
    let session = UserSessionManager.getUserSession().getOrThrow()
    println("正在处理用户 ${session.userId} 的请求1...")
}

func processing2() {
    // 获取当前线程的用户会话信息
    let session = UserSessionManager.getUserSession().getOrThrow()
    println("正在处理用户 ${session.userId} 的请求2...")
}

main() {
    // 为用户liuyue创建一个线程
    let future1 = spawn {
        handleRequest("liuyue")
    }

    // 为用户zhangrongchao创建一个线程
    let future2 = spawn {
        handleRequest("zhangrongchao")
    }

    future1.get()
    future2.get()
}
