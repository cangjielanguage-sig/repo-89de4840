/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

// 表示动物园的类
class Zoo {
    var name = "动物园"

    // 其他成员略
}

// 表示动物的类
open class Animal {
    var name = "动物"

    // 其他成员略
}

// 表示大熊猫的类，是Animal的子类
class GiantPanda <: Animal {
    init() {
        name = "大熊猫"
    }

    // 其他成员略
}

func matchType(value: Any) {
    match (value) {
        case _: Zoo => println("动物园")
        case animal: Animal => println(animal.name)
        case _ => println("匹配失败")
    }
}

main() {
    var value: Any = GiantPanda()
    matchType(value)

    value = Zoo()
    matchType(value)

    value = "老虎"
    matchType(value)  
}
