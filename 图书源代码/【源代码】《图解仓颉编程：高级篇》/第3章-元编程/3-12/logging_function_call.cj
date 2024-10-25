/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */
 
macro package my_macros

import std.ast.*

// 调用时需要导入标准库fs包的Path、File和OpenOption，以及time包的DateTime
public macro LogFunctionCall(attrs: Tokens, input: Tokens) {
    // 如果属性宏传入的属性为true，则将函数被调用的时间写入日志文件，否则不写入日志
    if (attrs.size != 1 || attrs[0].value != "true") {
        return input
    }

    let funcDecl = FuncDecl(input)
    quote(
        func $(funcDecl.identifier) ($(funcDecl.funcParams)) {
            let path = Path("./src/my_macros/log.txt")
            try (file = File(path, CreateOrAppend)) {
                file.write("${DateTime.now()}\n".toArray())
            }
            $(funcDecl.block.nodes)
        }
    )
}
