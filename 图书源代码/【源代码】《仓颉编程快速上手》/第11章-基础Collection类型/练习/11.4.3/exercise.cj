/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

import std.collection.HashMap

main() {
    let friends = HashMap([("小虹", 19), ("小岚", 20), ("小律", 18)])
    println(friends)

    // 使用下标语法向HashMap中添加键值对
    friends["小辉"] = 20
    println(friends)

    // 使用下标语法修改指定键对应的值
    friends["小岚"] = 21
    println(friends)

    // 调用put函数向HashMap中添加键值对
    friends.put("小白", 19)
    println(friends)

    // 调用put函数修改指定键对应的值
    friends.put("小律", 20)
    println(friends)

    // 调用putAll函数添加或修改键值对
    let arr = [("小晴", 18), ("小白", 20)]
    friends.putAll(arr)
    println(friends)

    // 调用putIfAbsent函数添加键值对
    friends.putIfAbsent("小黑", 23)
    println(friends)
}
