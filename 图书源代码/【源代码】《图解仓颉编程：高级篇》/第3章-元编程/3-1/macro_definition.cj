/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */
 
macro package my_macros

import std.ast.*

// 宏定义
public macro Square(input: Tokens): Tokens {
    return input + Token(MUL) + input  // 关键字return可以省略
}
