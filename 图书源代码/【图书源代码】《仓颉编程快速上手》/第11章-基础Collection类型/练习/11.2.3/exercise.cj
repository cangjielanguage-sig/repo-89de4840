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
}
