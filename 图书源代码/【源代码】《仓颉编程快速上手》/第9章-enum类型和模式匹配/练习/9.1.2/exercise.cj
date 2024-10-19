/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */
 
// 表示订单状态的enum类型
enum OrderStatus {
    | NewOrder | ProcessingOrder(Int64) | ShippedOrder(String, String)
}

main() {
    let orderStatus1 = NewOrder
    let orderStatus2 = ProcessingOrder(25)
    let orderStatus3 = ShippedOrder("某快递", "0123")

    let orderStatus4 = OrderStatus.NewOrder
    let orderStatus5 = OrderStatus.ProcessingOrder(25)
    let orderStatus6 = OrderStatus.ShippedOrder("某快递", "0123")
}
