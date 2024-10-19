/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

main() {
    var age: UInt8 = 30  // 实际编程实践中age的值应该是通过一些方式输入的变化的值
    var price: Int64 = 0

    if (age <= 80) {
        if (age <= 4) {
            price = 60
        } else if (age <= 18) {
            price = 100
        } else if (age < 60) {
            price = 120
        } else {
            price = 0
        }

        println("票价：${price}元")
    } else {
        println("请在19 ~ 60岁的家人陪同下入园。")
    }
}
