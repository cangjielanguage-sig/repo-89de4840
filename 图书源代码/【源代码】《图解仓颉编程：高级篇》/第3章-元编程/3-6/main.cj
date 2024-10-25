/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */
 
import var_decl_macros.ChangeVarDecl

main() {
    @ChangeVarDecl let v1: String = "123"
    v1 = "abc"
    println(v1)  // 输出：abc

    @ChangeVarDecl let v2 = 10
    v2 = 20
    println(v2)  // 输出：20

    @ChangeVarDecl let v3: Bool = false
    v3 = true
    println(v3)  // 输出：true
}
