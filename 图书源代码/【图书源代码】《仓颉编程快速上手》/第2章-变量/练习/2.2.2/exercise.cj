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

    // 对可变变量进行赋值
    parkingNumber = 669
    shopNumber = "2-24B"
    isAirConditionerOn = true

    // 输出修改过的变量
    println(parkingNumber)
    println(shopNumber)
    println(isAirConditionerOn)

    // 使用赋值表达式对童鞋减价
    childrenShoesPrice = childrenShoesPrice - 19.8
    println(childrenShoesPrice.format(".2"))

    // 使用复合赋值表达式对童鞋打折
    childrenShoesPrice *= 0.9
    println(childrenShoesPrice.format(".2"))
}
