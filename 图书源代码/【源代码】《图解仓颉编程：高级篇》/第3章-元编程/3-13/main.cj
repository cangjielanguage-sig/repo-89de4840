/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */
 
import std.fs.{Path, File, OpenOption}
import std.time.DateTime

import my_macros.LogFunctionCall

@LogFunctionCall[true]
func test() {
    println("这是一个测试函数")
}

main() {
    test()
}
