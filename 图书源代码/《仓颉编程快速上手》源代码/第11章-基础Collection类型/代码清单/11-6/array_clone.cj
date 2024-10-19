/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

main() {
    let seasonalFruits = ["西瓜", "山竹", "葡萄", "菠萝", "芒果"]
    let favorFruits = seasonalFruits.clone()
    println("修改前：")
    println("\t当季的水果 ${seasonalFruits}")
    println("\t喜爱的水果 ${favorFruits}")

    seasonalFruits[..2] = ["木瓜", "杨梅"]
    println("\n修改seasonalFruits之后：")
    println("\t当季的水果 ${seasonalFruits}")
    println("\t喜爱的水果 ${favorFruits}")

    favorFruits[4] = "桃子"
    println("\n修改favorFruits之后：")
    println("\t当季的水果 ${seasonalFruits}")
    println("\t喜爱的水果 ${favorFruits}")
}
