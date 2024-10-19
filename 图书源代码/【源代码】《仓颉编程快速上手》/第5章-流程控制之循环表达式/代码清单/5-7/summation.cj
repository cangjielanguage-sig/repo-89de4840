/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

main() {
    var counter = 0
    var sum = 0  // 表示6的倍数之和

    while (true) {
        counter++
        if (counter % 6 != 0) {
            continue
        }

        sum += counter  // 将6的倍数累加到sum上
        if (sum % 10 == 0) {
            break
        }
    }

    println("从6的1倍加到${counter / 6}倍的和为：${sum}")
}
