/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */
 
import std.ast.*

class MyVisitor <: Visitor {
    protected override func visit(funcDecl: FuncDecl) {
        println("函数名：${funcDecl.identifier.value}")
        breakTraverse()
    }

    protected override func visit(incOrDecExpr: IncOrDecExpr) {
        println(incOrDecExpr.toTokens())
    }
}

main() {
    let tokens = quote(
        class Test {
            var a: Int64 = 10

            func increaseA() {
                a++
            }
        }
    )
    let classDecl = ClassDecl(tokens)

    classDecl.traverse(MyVisitor())  // 遍历classDecl对应的AST节点
}
