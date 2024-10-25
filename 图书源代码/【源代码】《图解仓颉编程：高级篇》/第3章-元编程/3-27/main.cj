/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */
 
import my_macros.GenerateProps

@GenerateProps
class User {
    let userId: UInt64
    var userName: String

    init(userId: UInt64, userName: String) {
        this.userId = userId
        this.userName = userName
    }
}

main() {}
