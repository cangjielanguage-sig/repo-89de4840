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

    // 调用remove函数删除HashSet中不存在的元素
    println("\n删除元素")
    var result = cleaningSupplies.remove("抹布")
    println(result)
    println(cleaningSupplies)

    // 调用remove函数删除HashSet中存在的元素
    result = cleaningSupplies.remove("牙膏")
    println(result)
    println(cleaningSupplies)

    // 调用removeAll函数从HashSet中删除多个元素
    let items1 = ["厕纸", "香皂", "抹布", "洁厕灵"]
    cleaningSupplies.removeAll(items1)
    println(cleaningSupplies)

    // 调用retainAll函数从HashSet中保留多个元素
    let items2 = HashSet(["扫帚", "洗衣粉", "拖把", "洗发水", "水桶", "洗面奶"])
    cleaningSupplies.retainAll(items2)
    println(cleaningSupplies)

    // 调用removeIf函数从HashSet中删除"洗衣粉"
    cleaningSupplies.removeIf {item => item == "洗衣粉"}
    println(cleaningSupplies)

    // 调用clear函数从HashSet中删除所有元素
    cleaningSupplies.clear()    
    println(cleaningSupplies)
}
