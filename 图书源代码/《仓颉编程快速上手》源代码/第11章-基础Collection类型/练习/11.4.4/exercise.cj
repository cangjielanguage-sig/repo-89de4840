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

    // 当指定键存在时，调用remove函数删除指定键值对
    println("\n删除元素")
    var age = friends.remove("小白")
    println(age)
    println(friends)

    // 当指定键不存在时，调用remove函数删除指定键值对
    age = friends.remove("小黑")
    println(age)
    println(friends)

    // 调用removeAll函数删除多个键值对，如果指定的键存在，则删除相应的键值对
    friends.removeAll(["小晴", "小辉"])
    println(friends)

    // 调用removeIf函数删除姓名为"小虹"或"小律"的键值对
    friends.removeIf {name, _ => name == "小虹" || name == "小律"}
    println(friends)

    // 调用clear函数删除所有键值对
    friends.clear()
    println(friends)
}
