/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */
 
import my_macros.ChangeBinOp

main() {
    var num: Int64

    num = @ChangeBinOp[](2 + 3)
    println(num)  // 输出：5

    num = @ChangeBinOp[*](2 + 3)
    println(num)  // 输出：6
}
