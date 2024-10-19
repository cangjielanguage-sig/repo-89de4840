/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

main() {
    var number = 0

    do {
        number++
        if (number % 2 != 0) {
            continue  // 如果number为奇数，则结束本轮循环，开始下一轮循环
        }        
        print("${number}\t")
    } while (number < 20)
}
