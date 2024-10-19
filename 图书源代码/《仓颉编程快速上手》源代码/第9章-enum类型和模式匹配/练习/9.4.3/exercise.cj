/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

enum OrderStatus {
    | NewOrder | ProcessingOrder(Int64) | ShippedOrder(String, String)
}

main() {
    var orderStatus = NewOrder
    // 枚举模式，匹配无参构造器
    if (let NewOrder <- orderStatus) {
        println("新订单")
    }

    orderStatus = ProcessingOrder(20)
    // 枚举模式，匹配有参构造器
    if (let ProcessingOrder(number) <- orderStatus) {
        println("处理中 前面排队的订单有${number - 1}个")
    }
}
