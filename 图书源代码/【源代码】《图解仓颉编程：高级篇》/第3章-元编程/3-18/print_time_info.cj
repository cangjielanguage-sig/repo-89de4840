/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */
 
macro package my_macros

import std.ast.*

// 获取函数名
public macro GetFuncIdentifier(input: Tokens) {
    let funcDecl = FuncDecl(input)
    SetItem("funcName", funcDecl.identifier.value)  // 将函数名发送给外层宏

    input
}

// 调用时需要导入time包的DateTime
public macro PrintFuncCallTime(input: Tokens) {
    // 获取内层宏发送的函数名信息
    let funcName = GetChildMessages("GetFuncIdentifier")[0].getString("funcName")

    let funcDecl = FuncDecl(input)
    quote(
        func $(funcDecl.identifier) ($(funcDecl.funcParams)) {
            let info = $funcName + "\t" + DateTime.now().toString()
            println(info)
            $(funcDecl.block.nodes)
        }
    )
}
