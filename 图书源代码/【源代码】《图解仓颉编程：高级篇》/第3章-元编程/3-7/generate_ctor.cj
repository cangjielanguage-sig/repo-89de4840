/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */
 
macro package class_decl_macros

import std.ast.*

public macro GenerateCtor(input: Tokens) {
    let classDecl = ClassDecl(input)

    // 要添加的构造函数
    let tokens = quote(
        public init(title: String) {
            this.title = title
            this.author = "佚名"
        }
    )
    let overloadedCtor = FuncDecl(tokens)

    // 添加构造函数到classDecl的定义体
    classDecl.body.decls.append(overloadedCtor)

    classDecl.toTokens()
}
