/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

enum DifficultyLevel {
    Level(String)
}

main() {
    // 在for-in表达式中使用irrefutable枚举模式
    for (Level(value) in [Level("Easy"), Level("Medium"), Level("Hard")]) {
        println("level: ${value}")
    }
}
