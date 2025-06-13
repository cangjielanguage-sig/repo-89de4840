/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */
 
macro package var_decl_macros

import std.ast.*

public macro ChangeVarDecl(input: Tokens) {
    let varDecl = VarDecl(input)

    // 如果变量是以let声明的，则改为以var声明
    if (varDecl.keyword.value == "let") {
        varDecl.keyword = Token(VAR)
    }

    varDecl.toTokens()  // 宏输出为Tokens类型
}
