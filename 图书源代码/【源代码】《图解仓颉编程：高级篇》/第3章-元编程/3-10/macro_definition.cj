/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */
 
macro package my_macros

import std.ast.*

public macro ChangeBinOp(attrs: Tokens, input: Tokens) {
    if (attrs.size != 1) {
        return input
    }

    let binExpr = BinaryExpr(input)
    binExpr.op = attrs[0]  // 修改二元操作符
    return binExpr.toTokens()
}
