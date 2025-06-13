/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */
 
// 表示订单状态的enum类型
enum OrderStatus {
    | NewOrder | ProcessingOrder(Int64) | ShippedOrder(String, String)
}
