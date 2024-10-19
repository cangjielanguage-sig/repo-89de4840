/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

import std.collection.HashSet

main() {
    let cleaningSupplies = HashSet(["香皂", "洗发水", "洗衣粉", "牙膏"])
    println(cleaningSupplies)

    // 调用put函数向HashSet中添加单个元素
    cleaningSupplies.put("洗洁精")
    println(cleaningSupplies)

    // 如果添加的元素已经存在，则添加失败
    cleaningSupplies.put("牙膏")
    println(cleaningSupplies)

    // 调用putAll函数向HashSet中添加多个元素
    cleaningSupplies.putAll(["洗面奶", "卸妆油"])
    println(cleaningSupplies)

    // 如果添加的元素已经存在，则不添加
    cleaningSupplies.putAll(["洁厕灵", "洗洁精", "洗衣粉"])
    println(cleaningSupplies)
}
