/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

import std.collection.ArrayList

main() {
    let furniture = ArrayList(["沙发", "书桌", "茶几", "书架"])

    // 使用for-in表达式遍历ArrayList
    println("使用for-in表达式遍历ArrayList")
    for (piece in furniture) {
        print("\t${piece}")
    }

    // 通过切片访问ArrayList的部分元素
    println("\n通过切片访问ArrayList的部分元素")
    println(furniture[..2])  // 相当于：println(furniture.slice(0..2))
    println(furniture[2..])  // 相当于：println(furniture.slice(2..4))
    println(furniture[1..=3])  // 相当于：println(furniture.slice(1..=3))

    // 通过下标语法访问ArrayList的单个元素
    println("通过下标语法访问ArrayList的单个元素")
    println(furniture[0])
    println(furniture[1])
    println(furniture[3])

    // 判断ArrayList是否包含某个特定的元素
    println("判断ArrayList是否包含某个特定的元素")
    println(furniture.contains("鞋柜"))
    println(furniture.contains("书桌"))

    // 使用下标语法修改ArrayList的单个元素
    println("使用下标语法修改ArrayList的单个元素")
    furniture[2] = "梳妆台"
    println(furniture)

    // 使用切片获得ArrayList的副本
    println("使用切片获得ArrayList的副本")
    let furnitureCopy = furniture[..]
    furniture[0] = "椅子"  // 修改furniture
    furnitureCopy[0] = "凳子"  // 修改furnitureCopy
    println(furniture)
    println(furnitureCopy)
}
