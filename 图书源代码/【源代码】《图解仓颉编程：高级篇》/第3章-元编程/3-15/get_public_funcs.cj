/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */
 
macro package class_decl_macros

import std.ast.*

import get_info_macros.GetFuncSignature

// 获取类中所有public函数的签名
public macro GetPublicFuncSigs(input: Tokens) {
    let classDecl = ClassDecl(input)
    let funcSigs = StringBuilder()

    for (decl in classDecl.body.decls) {
        if (decl is FuncDecl) {
            let funcDecl = (decl as FuncDecl).getOrThrow()
            for (modifier in funcDecl.modifiers) {
                if (modifier.keyword.value == "public") {
                    // 调用宏GetFuncSignature
                    @GetFuncSignature[funcSignature](funcDecl)
                    funcSigs.append("${funcSignature}\n")
                    break
                }
            }
        }
    }

    if (funcSigs.size == 0) {
        println("类中没有public函数")
    } else {
        println("类中的public函数：\n${funcSigs}")
    }

    input
}
