/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

import std.collection.ArrayList

main() {
    let tools = ArrayList(["铁锤", "卷尺", "起子", "扳手", "胶带"])

    // 使用for-in表达式遍历ArrayList
    for (tool in tools) {
        print("${tool}\t")
    }

    // 通过切片访问ArrayList的部分元素
    println("\n${tools[3..]}")
    println("${tools.slice(3..5)}")  // 与Array的slice函数不同，参数是Range字面量  

    // 通过下标语法访问ArrayList的单个元素
    println(tools[2])

    // 判断ArrayList是否包含某个特定的元素
    println(tools.contains("卷尺"))
    println(tools.contains("钢丝钳"))
}
