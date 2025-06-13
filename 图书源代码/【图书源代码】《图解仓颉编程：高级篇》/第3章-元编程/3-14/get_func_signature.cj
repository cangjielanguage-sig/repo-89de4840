/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */
 
macro package get_info_macros

import std.ast.*

// 获取函数签名
public macro GetFuncSignature(attrs: Tokens, input: Tokens) {
    quote(
        var $attrs = $input.modifiers.toTokens()
        if ($input.identifier.value != "init") {
            $attrs += Token(FUNC)
        }
        $attrs += $input.identifier
        $attrs += Token(LPAREN) + $input.funcParams.toTokens() + Token(RPAREN)
        if ($input.colon.value == ":") {
            $attrs += Token(COLON) + $input.declType.toTokens()
        }
    )
}
