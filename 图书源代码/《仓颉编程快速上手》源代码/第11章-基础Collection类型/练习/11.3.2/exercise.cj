/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

import std.collection.HashSet

main() {
    let cleaningSupplies = HashSet(["香皂", "洗发水", "洗衣粉", "牙膏"])
    
    // 使用for-in表达式遍历HashSet
    println("使用for-in表达式遍历HashSet")
    for (item in cleaningSupplies) {
        print("\t${item}")
    }

    // 调用contains函数判断HashSet中是否包含给定的元素
    println("\n调用contains函数判断HashSet中是否包含给定的元素")
    println(cleaningSupplies.contains("洗衣粉"))
    println(cleaningSupplies.contains("洗衣液"))

    // 调用containsAll函数判断HashSet中是否同时包含多个给定的元素
    println("调用containsAll函数判断HashSet中是否同时包含多个给定的元素")
    println(cleaningSupplies.containsAll(["香皂", "洗发水"]))
    println(cleaningSupplies.containsAll(["洗衣液", "洗发水"]))
}
