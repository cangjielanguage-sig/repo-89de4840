/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */
 
macro package usage_of_attribute

import std.ast.*

public macro SetAttribute(newUserName: Tokens, input: Tokens) {
    let varDecl = VarDecl(input)

    // 调用hasAttr函数判断节点是否具有属性user
    if (!varDecl.hasAttr("user")) {
        return input
    }

    // 调用getAttrs函数获取节点属性
    var attrs = varDecl.getAttrs()
    quote(
        $attrs.userName = $newUserName
        $input
    )
}
