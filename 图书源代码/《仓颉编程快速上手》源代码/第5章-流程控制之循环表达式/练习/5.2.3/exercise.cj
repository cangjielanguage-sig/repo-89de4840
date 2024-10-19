/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

main() {
    var number = 0
    var sum = 0

    while (number < 10) {       
        number++
        if (number % 2 == 0) {
            continue  // 跳过偶数
        }

        sum += number  // 将奇数累加到sum上       
        if (number == 7) {
            break  // 当number为7时提前结束循环
        }
    }

    println("从1加到${number}的所有奇数之和为：${sum}")
}
