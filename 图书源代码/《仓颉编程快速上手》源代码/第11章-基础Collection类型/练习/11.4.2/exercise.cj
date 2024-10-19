/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

import std.collection.HashMap

main() {
    let friends = HashMap([("小虹", 19), ("小岚", 20), ("小律", 18)])

    // 使用for-in表达式遍历HashMap的键
    println("使用for-in表达式遍历HashMap的键")
    for (name in friends.keys()) {
        print("\t${name}")
    }

    // 使用for-in表达式遍历HashMap的值
    println("使用for-in表达式遍历HashMap的值")
    for (age in friends.values()) {
        print("\t${age}")
    }

    // 使用for-in表达式遍历HashMap的键值对
    println("使用for-in表达式遍历HashMap的键值对")
    for ((name, age) in friends) {
        println("${name}: ${age}")
    }

    // 使用下标语法获取指定键对应的值
    println("使用下标语法获取指定键对应的值") 
    println(friends["小岚"])   

    // 调用contains函数判断HashMap中是否包含指定的键
    println("调用contains函数判断HashMap中是否包含指定的键") 
    println(friends.contains("小红"))
    println(friends.contains("小虹"))

    // 调用containsAll函数判断HashMap中是否包含多个指定的键
    println("调用containsAll函数判断HashMap中是否包含多个指定的键") 
    println(friends.containsAll(["小律", "小岚"]))
    println(friends.containsAll(["小律", "小蓝"]))
}
