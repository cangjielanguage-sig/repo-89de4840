/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

import std.collection.ArrayList

main() {
    let stationery = ["钢笔", "直尺", "圆规", "剪刀", "记号笔"]
    let tools = ArrayList(["铁锤", "卷尺", "起子", "扳手", "胶带"])
    
    // 要创建Array部分元素的副本，可以通过切片结合clone函数
    let stationeryCopy = stationery[..3].clone()
    println(stationeryCopy)

    // 要创建ArrayList部分元素的副本，可以直接使用切片
    let toolsCopy = tools[..3]
    println(toolsCopy)
}
