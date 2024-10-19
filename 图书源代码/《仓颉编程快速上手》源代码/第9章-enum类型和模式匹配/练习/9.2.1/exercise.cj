/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

// 表示订单状态的enum类型
enum OrderStatus {
    | NewOrder | ProcessingOrder(Int64) | ShippedOrder(String, String)
}

func matchEnumValue(enumValue: OrderStatus) {
    match (enumValue) {
        case NewOrder => println("新订单\n")

        // 如果待发货的订单序号小于100，则尽快处理
        case ProcessingOrder(number) where number < 100 =>
            println("进度较慢，请尽快处理\n")
        case ProcessingOrder(number) =>
            println("处理中，前面排队的订单有${number - 1}个\n")

        case ShippedOrder(carrier, trackingNumber) =>
            println("已发货\n\t承运人：${carrier}\n\t追踪号：${trackingNumber}")
    }
}

main() {
    var orderStatus = NewOrder
    matchEnumValue(orderStatus)

    orderStatus = ProcessingOrder(10)
    matchEnumValue(orderStatus)
    
    orderStatus = ProcessingOrder(200)
    matchEnumValue(orderStatus)

    orderStatus = ShippedOrder("某快递", "0123")
    matchEnumValue(orderStatus)
}
