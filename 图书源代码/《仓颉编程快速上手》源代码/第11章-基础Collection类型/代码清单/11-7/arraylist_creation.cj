/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

import std.collection.ArrayList

main() {
    // 创建一个空的ArrayList
    let arrList1 = ArrayList<Int64>()
    println(arrList1)

    // 将Array字面量转换为ArrayList
    let arrList2 = ArrayList(["黄河", "长江"])
    println(arrList2)

    // 将其他Collection转换为ArrayList
    let arr = ["钢笔", "直尺", "圆规", "剪刀", "记号笔"]
    let arrList3 = ArrayList(arr)
    println(arrList3)

    // 通过lambda表达式对ArrayList的元素进行初始化
    let arrList4 = ArrayList<Int64>(5, {index => (index + 1) * 2})
    println(arrList4)
}
