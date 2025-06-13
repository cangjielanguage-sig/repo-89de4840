/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */
 
import std.time.DateTime

import my_macros.{GetFuncIdentifier, PrintFuncCallTime}

@PrintFuncCallTime
@GetFuncIdentifier
func test() {
    println("这是一个测试函数")
}

main() {
    test()
}
