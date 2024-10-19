/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

import std.collection.ArrayList

main() {
    let furniture = ArrayList(["沙发", "书桌", "茶几", "书架"])
    println(furniture)

    // 调用append函数向ArrayList末尾添加单个元素
    furniture.append("鞋柜")
    println(furniture)

    // 调用appendAll函数向ArrayList末尾添加多个元素
    var otherFurniture = ["梳妆台", "床头柜"]
    furniture.appendAll(otherFurniture)
    println(furniture)

    // 调用prepend函数向ArrayList中插入单个元素
    furniture.prepend("衣橱")
    println(furniture)

    // 调用prependAll函数向ArrayList中插入多个元素
    otherFurniture = ["餐桌", "餐椅"]
    furniture.prependAll(otherFurniture)
    println(furniture)

    // 调用insert函数向ArrayList中插入单个元素
    furniture.insert(1, "衣橱")
    println(furniture)

    // 调用insertAll函数向ArrayList中插入多个元素
    otherFurniture = ["餐桌", "餐椅"]
    furniture.insertAll(3, otherFurniture)
    println(furniture)

    // 调用remove函数删除指定索引的元素，并获取被删除的元素值
    let deletedPiece = furniture.remove(3)
    println("\n被删除的元素为：${deletedPiece}")
    println(furniture)

    // 调用remove函数删除多个连续的元素
    furniture.remove(6..9)
    println(furniture)

    // 调用removeIf函数删除所有的"茶几"
    furniture.removeIf {elem => elem == "茶几"}
    println(furniture)

    // 调用clear函数删除所有元素
    furniture.clear()
    println(furniture)
}
