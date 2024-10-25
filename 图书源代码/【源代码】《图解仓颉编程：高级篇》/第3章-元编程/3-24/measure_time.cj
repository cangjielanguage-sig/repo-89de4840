/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */
 
macro package my_macros

import std.ast.*
import std.collection.ArrayList

/*
 * 调用时需要导入time包的DateTime和Duration
 * input必须是FuncDecl但不能是递归函数
 */
public macro MeasureTime(input: Tokens) {
    let funcDecl = FuncDecl(input)

    let funcModifiers = funcDecl.modifiers  // 获取修饰符
    let funcName = funcDecl.identifier  // 获取函数名，作为外部的函数名
    let params = funcDecl.funcParams  // 获取参数列表

    // 获取函数返回值类型
    var returnType = Tokens()
    if (funcDecl.colon.value == ":") {
        returnType = quote(: $(funcDecl.declType))
    }

    // 处理调用函数nestedFunc时的实参列表
    var funcArgs = ArrayList<Token>()  // 存储形参名的动态数组
    for (param in params) {
        funcArgs.append(param.identifier)
    }
    // 准备实参列表
    var args = Tokens()
    if (funcArgs.size == 0) {
        args = quote(())  // 实参列表形如：()
    } else if (funcArgs.size == 1) {
        args = quote(($(funcArgs[0])))  // 实参列表形如：(a)
    } else {
        // 实参列表形如：(a, b, c)
        args += Token(LPAREN)
        for (i in 0..(funcArgs.size - 1)) {
            args += funcArgs[i] + Token(COMMA)  // COMMA表示逗号
        }
        args += funcArgs[funcArgs.size - 1] + Token(RPAREN)
    }

    quote(
        $funcModifiers func $funcName ($params) $returnType {
            func nestedFunc ($params) $returnType $(funcDecl.block)

            let startTime = DateTime.now()
            let returnValue = nestedFunc $args
            let endTime = DateTime.now()
            println("运行时间：${(endTime - startTime).toMicroseconds()} us")
            returnValue
        }
    )
}
