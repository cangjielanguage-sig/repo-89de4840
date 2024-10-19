/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

// 表示炒锅的类
class Pot {
    var name = "炒锅"

    // 其他成员略
}

// 表示家用电器的类
open class Appliances {
    var name = "家用电器"

    // 其他成员略
}

// 表示吸尘器的类，是Appliances的子类
class VacuumCleaner <: Appliances {
    init() {
        name = "吸尘器"
    }

    // 其他成员略
}

func matchType(tool: Any) {
    match(tool) {
        case _: Pot => println("炒锅")
        case appliances: Appliances => println(appliances.name)
        case _ => println("匹配失败")
    }
}

main() {
    var tool: Any = VacuumCleaner()
    matchType(tool)

    tool = Pot()
    matchType(tool)

    tool = 9
    matchType(tool)
}
