/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */
 
import std.ast.*

struct TestBinaryExpr <: ToTokens {
    var leftExpr: Int64
    var rightExpr: Int64
    var binaryOperator: TokenKind

    init(leftExpr: Int64, rightExpr: Int64, binaryOperator: TokenKind) {
        this.leftExpr = leftExpr
        this.rightExpr = rightExpr
        this.binaryOperator = binaryOperator
    }

    public func toTokens() {
        // 亦可写作leftExpr.toTokens() + Token(binaryOperator) + rightExpr.toTokens()
        quote($leftExpr) + Token(binaryOperator) + quote($rightExpr)
    }
}

main() {
    let testBinaryExpr = TestBinaryExpr(2, 3, ADD)

    let tokens1 = quote($testBinaryExpr)
    println(tokens1)

    let tokens2 = quote($(testBinaryExpr))
    println(tokens2)

    let tokens3 = quote($testBinaryExpr.leftExpr)
    println(tokens3)

    let tokens4 = quote($(testBinaryExpr.leftExpr))
    println(tokens4)
}
