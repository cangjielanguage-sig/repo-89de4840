/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

import std.collection.*

main() {
    // 构造一个空的HashMap
    let map1 = HashMap<Int64, Int64>()
    println(map1)

    // 将Array字面量转换为HashMap，Array的元素类型必须为(K, V)的二元组
    let map2 = HashMap([("李白", "太白"), ("杜甫", "子美"), ("白居易", "乐天")])
    println(map2)

    // 将其他Collection转换为HashMap，Collection的元素类型必须为(K, V)的二元组
    let arrList = ArrayList([("北京", "010"), ("南京", "025")])
    let map3 = HashMap(arrList)
    println(map3)

    // 通过lambda表达式或函数对HashMap的元素进行初始化
    let map4 = HashMap<Int64, Int64>(5, {num => (num, 0)})
    println(map4)
}
