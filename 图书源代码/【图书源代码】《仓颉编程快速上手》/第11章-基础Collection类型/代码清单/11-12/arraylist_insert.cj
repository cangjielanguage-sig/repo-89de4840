/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

import std.collection.ArrayList

main() {
    let sports = ArrayList(["篮球", "网球", "足球", "排球"])
    println(sports)

    // 调用insert函数向ArrayList中添加单个元素
    sports.insert(2, "游泳")
    println(sports)

    // 调用insertAll函数向ArrayList中添加多个元素
    let favorSports = ["跳水", "跳高", "铅球"]
    sports.insertAll(2, favorSports)
    println(sports)
}
