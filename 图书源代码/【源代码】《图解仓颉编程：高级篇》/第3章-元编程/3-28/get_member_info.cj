/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */
 
macro package my_macros

import std.ast.*

// 获取类的成员变量和成员函数信息
public macro GetMemberInfo(input: Tokens) {
    let classDecl = ClassDecl(input)
    let info = StringBuilder()
    var tokens = Tokens()  // 存储Tokens实例的临时变量

    // 处理类的信息
    tokens = quote($(classDecl.modifiers) class $(classDecl.identifier))
    info.append("${tokens} {\n")

    let decls = classDecl.body.decls  // 获取类的定义体
    for (decl in decls) {
        // 如果decl具有属性"Skip"，则不输出相关信息
        if (decl.hasAttr("Skip")) {
            continue
        }

        // 处理成员变量信息
        if (decl is VarDecl) {
            let varDecl = (decl as VarDecl).getOrThrow()

            tokens = quote($(varDecl.modifiers))  // 修饰符
            tokens += quote($(varDecl.keyword))  // 定义关键字
            tokens += quote($(varDecl.identifier))  // 变量名

            // 变量类型
            if (varDecl.colon.value == ":") {
                tokens += quote(: $(varDecl.declType))
            }

            // 初始值
            if (varDecl.assign.value == "=") {
                tokens += quote( = $(varDecl.expr))
            }

            info.append("    ${tokens}\n")
        }

        // 处理成员函数信息
        if (decl is FuncDecl) {
            let funcDecl = (decl as FuncDecl).getOrThrow()

            tokens = quote($(funcDecl.modifiers))  // 修饰符
            
            // 定义关键字
            if (funcDecl.identifier.value != "init") {
                tokens += quote( func )
            }

            tokens += quote($(funcDecl.identifier))  // 函数名
            tokens += quote(($(funcDecl.funcParams)))  // 参数列表

            // 返回值类型
            if (funcDecl.colon.value == ":") {
                tokens += quote(: $(funcDecl.declType))
            }

            info.append("    ${tokens}\n")
        }
    }
    info.append("}")

    println(info)  // 输出类的成员变量和成员函数的信息
        
    input  // 该宏没有修改传入的类，将原代码返回
}
