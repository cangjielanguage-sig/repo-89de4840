/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

main() {
    // 使用lambda表达式对Array的元素进行初始化
    let numbers = Array<Int64>(4, {index => 5 * (index + 1)})
    println(numbers)
    println("size: ${numbers.size}")
    println(numbers.isEmpty())
}
