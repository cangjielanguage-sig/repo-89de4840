/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

import std.collection.*

main() {
    // 创建一个空的HashSet
    let set1 = HashSet<Int64>()
    println(set1)

    // 将Array字面量转换为HashSet，重复的元素会被自动去除
    let set2 = HashSet(["铅笔", "钢笔", "剪刀", "橡皮", "钢笔", "橡皮"])
    println(set2)

    // 将其他Collection转换为HashSet
    let arrList = ArrayList(["排球", "篮球", "足球", "排球"])
    let set3 = HashSet(arrList)
    println(set3)

    // 通过lambda表达式或函数对HashSet的元素进行初始化
    let set4 = HashSet<Int64>(4, {num => num * 2 + 5})
    println(set4)
}
