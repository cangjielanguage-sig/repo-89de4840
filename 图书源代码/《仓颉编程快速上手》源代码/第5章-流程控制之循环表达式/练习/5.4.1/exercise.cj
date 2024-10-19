/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

main() {
    // 使用穷举法寻找水仙花数
    // 方法一
    println("方法一")
    for (number in 100..1000) {
        var a = number / 100         // a为百位上的数字
        var b = number / 10 % 10  // b为十位上的数字
        var c = number % 10          // c为个位上的数字

        if (a ** 3 + b ** 3 + c ** 3 == number) {
            println("${number} : ${a} ** 3 + ${b} ** 3 + ${c} ** 3")
        }
    }

    // 方法二
    println("\n方法二")
    for (a in 1..10) {          // a为百位上的数字，取值范围为1 ~ 9
        for (b in 0..10) {      // b为十位上的数字，取值范围为0 ~ 9
            for (c in 0..10) {  // c为个位上的数字，取值范围为0 ~ 9
                var number = 100 * a + 10 * b + c
                if (a ** 3 + b ** 3 + c ** 3 == number) {
                    println("${number} : ${a} ** 3 + ${b} ** 3 + ${c} ** 3")
                }
            }
        }
    }
}
