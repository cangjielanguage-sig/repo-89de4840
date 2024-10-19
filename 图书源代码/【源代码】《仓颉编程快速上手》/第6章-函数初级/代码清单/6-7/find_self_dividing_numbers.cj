/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

// 使用穷举法找出start ~ end以内的自除数
func findSelfDividingNumbers(start: Int64, end: Int64) {
    for (number in start..=end) {
        if (isSelfDividingNumber(number)) {
            print("${number}\t")
        }
    }
}

// 判断number是否是一个自除数
func isSelfDividingNumber(number: Int64) {
    var n = number
    var r: Int64

    while (n > 0) {
        r = n % 10
        // 包含0的数不是自除数，不能被r整除的数不是自除数
        if (r == 0 || number % r != 0) {
            return false
        }
        n /= 10
    }

    return true
}

main() {
    // 找出90 ~ 130以内的自除数
    findSelfDividingNumbers(90, 130)
}
