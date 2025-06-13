/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */
 
macro package my_macros

import std.ast.*

// 调用时需要导入collection包的HashMap
public macro Memoized(attrs: Tokens, input: Tokens) {
    if (attrs.size != 1 || attrs[0].value != "true") {
        return input
    }

    let funcDecl = FuncDecl(input)
    let funcName = funcDecl.identifier

    quote(
        let memoMap = HashMap<Int64, Int64>()
        
        func $funcName(n: Int64): Int64 {
            if (memoMap.contains(n)) {
                return memoMap.get(n).getOrThrow()
            }

            if (n == 1 || n == 2) {
                return 1
            }

            let returnValue = $funcName(n - 1) + $funcName(n - 2)
            memoMap.put(n, returnValue)
            returnValue
        }
    )
}
