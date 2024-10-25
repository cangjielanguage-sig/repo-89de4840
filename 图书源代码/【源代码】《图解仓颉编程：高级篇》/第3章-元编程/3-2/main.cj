/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */
 
import my_macros.Square

main() {
    var square = 9
    println(square)  // 输出：9

    // 宏调用
    square = @Square(3)
    println(square)  // 输出：9

    square = @Square(1 + 2)
    println(square)  // 输出：5

    square = @Square((1 + 2))
    println(square)  // 输出：9
}
