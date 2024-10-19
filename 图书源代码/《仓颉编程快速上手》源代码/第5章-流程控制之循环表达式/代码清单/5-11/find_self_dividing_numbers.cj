/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

main() {
    // 使用穷举法找出90 ~ 130以内的自除数
    for (number in 90..=130) {
        var n = number  // 将number存储在n中，便于之后对n重新赋值
        var flag = true  // flag为true表示number是自除数
        var r: Int64  // 用于存储余数

        while (n > 0) {
            r = n % 10  // 取出n的最末位，存储在r中
            
            // 包括0的数不是自除数，不能被r整除的数不是自除数
            if (r == 0 || number % r != 0) {
                flag = false
                break
            }

            n /= 10  // 去掉n的最末位
        }

        if (flag) {
            print("${number}\t")
        }
    }
}
