/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

enum DifficultyLevel {
    Level(String)
}

main() {
    // 在变量声明中使用绑定模式
    var age = 18

    // 在变量声明中使用通配符模式
    var (name, _) = ("《图解仓颉编程：高级篇》", "人民邮电出版社")
    println("书名：${name}")

    // 在变量声明中使用irrefutable元组模式
    var (bookName, publisher) = ("《图解仓颉编程：高级篇》", "人民邮电出版社")
    println("书名：${bookName} 出版社：${publisher}")

    // 在变量声明中使用irrefutable枚举模式
    var Level(level) = Level("中等")
    println("难度等级：${level}")
}
