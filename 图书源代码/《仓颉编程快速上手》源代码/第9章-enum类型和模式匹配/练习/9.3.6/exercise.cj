/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

enum DifficultyLevel {
    | Easy(UInt8) | Medium(UInt8) | Hard(UInt8)
}

func matchDifficultyLevel(level: DifficultyLevel) {
    match (level) {
        // 包含常量模式的枚举模式
        case Easy(3) | Easy(5) => println("简单 难度值：3或5") 

        // 包含绑定模式的枚举模式
        case Easy(value) => println("简单 难度值：${value}")
        case Medium(value) => println("中等 难度值：${value}")

        // 包含通配符模式的枚举模式
        case Hard(_) => println("困难 难度值较大")
    }
}

main() {
    var difficultyLevel = Easy(5)
    matchDifficultyLevel(difficultyLevel)

    difficultyLevel = Easy(8)
    matchDifficultyLevel(difficultyLevel)

    difficultyLevel = Medium(75)
    matchDifficultyLevel(difficultyLevel)

    difficultyLevel = Hard(96)
    matchDifficultyLevel(difficultyLevel)
}
