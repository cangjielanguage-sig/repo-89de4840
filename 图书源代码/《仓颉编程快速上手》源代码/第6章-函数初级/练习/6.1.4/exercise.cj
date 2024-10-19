/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

func isPerfectNumber(number: Int64) {
    var sum = 0
    for (i in 1..=(number / 2)) {
        if (number % i == 0) {
            sum += i
        }
    }

    if (sum == number) {
        return true
    } else {
        return false
    }
}

func findPerfectNumbers(start: Int64, end: Int64) {
    for (i in start..=end) {
        if (isPerfectNumber(i)) {
            println(i)
        }
    } 
}

main() {
    findPerfectNumbers(1, 1000)
}
