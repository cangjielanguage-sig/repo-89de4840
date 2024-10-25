/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */
 
import usage_of_attribute.SetAttribute

class User {
    let userID: String
    var userName: String

    init(userID: String, userName: String) {
        this.userID = userID
        this.userName = userName
    }
}

main() {
    let user = User("0001", "albert")

    @SetAttribute["kate"]
    @Attribute[user]
    var test = "测试内置宏"

    println(test)  // 输出：测试内置宏
    println(user.userName)  // 输出：kate
}
