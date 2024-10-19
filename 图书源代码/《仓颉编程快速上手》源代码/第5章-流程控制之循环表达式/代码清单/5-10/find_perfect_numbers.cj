/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

main() {
    // 使用穷举法寻找1000以内的完全数
    for (number in 1..=1000) {
        var sum = 0  // 表示number的所有真因子之和
        for (i in 1..=(number / 2)) {  // number的最大的真因子不会大于number / 2
            // 如果i是number的真因子，则把i累加到sum上去
            if (number % i == 0) {
                sum += i
            }
        }

        if (sum == number) {
            println(number)
        }
    }
}
