/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

main() {
    var number = 0

    do {
        number++
        if (number % 9 != 0) {
            continue
        }        
        print("${number}\t")
    } while (number < 50)
}
