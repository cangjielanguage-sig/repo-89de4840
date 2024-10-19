/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

import std.format.*

main() {
    var parkingNumber = 668
    var childrenShoesPrice = 99.8
    var shopNumber = "1-16A"
    var isAirConditionerOn = false
    
    // 读取变量值
    println(parkingNumber)
    println(childrenShoesPrice.format(".2"))  // 指定输出精度为小数点后2位
    println(shopNumber)
    println(isAirConditionerOn)
}
